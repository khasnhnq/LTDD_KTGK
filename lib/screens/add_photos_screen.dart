import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:image_picker/image_picker.dart';
import '../providers/photo_provider.dart';
import '../providers/user_provider.dart';
import '../models/photo_model.dart';

class AddPhotosScreen extends StatefulWidget {
  const AddPhotosScreen({super.key});

  @override
  State<AddPhotosScreen> createState() => _AddPhotosScreenState();
}

class _AddPhotosScreenState extends State<AddPhotosScreen> {
  final TextEditingController _searchController = TextEditingController();
  final ImagePicker _imagePicker = ImagePicker();
  List<PhotoModel> _filteredPhotos = [];
  List<PhotoModel> _selectedPhotos = [];
  bool _isLoading = false;
  String _searchQuery = '';

  @override
  void initState() {
    super.initState();
    _loadPhotos();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

Future<void> _loadPhotos() async {
    setState(() => _isLoading = true);
    
    final userProvider = context.read<UserProvider>();
    final photoProvider = context.read<PhotoProvider>();
    final userId = userProvider.currentUser?.id;
    
    if (userId != null) {
      await photoProvider.loadUserPhotos(userId);
      
      setState(() {
        _filteredPhotos = photoProvider.photos;
      });
    }
    
    setState(() => _isLoading = false);
  }

  void _filterPhotos(String query) {
    setState(() {
      _searchQuery = query;
      if (query.isEmpty) {
        _filteredPhotos = context.read<PhotoProvider>().photos;
      } else {
        _filteredPhotos = context.read<PhotoProvider>()
            .photos
            .where((p) => p.path.toLowerCase().contains(query.toLowerCase()))
            .toList();
      }
    });
  }

  Future<void> _takePhoto() async {
    try {
      final XFile? image = await _imagePicker.pickImage(
        source: ImageSource.camera,
        imageQuality: 80,
      );
      
      if (image != null) {
        await _uploadPhoto(image.path);
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error taking photo: $e')),
        );
      }
    }
  }

  Future<void> _pickFromGallery() async {
    try {
      final List<XFile> images = await _imagePicker.pickMultiImage(
        imageQuality: 80,
      );
      
      if (images.isNotEmpty) {
        for (final image in images) {
          await _uploadPhoto(image.path);
        }
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error picking images: $e')),
        );
      }
    }
  }

  Future<void> _uploadPhoto(String path) async {
    setState(() => _isLoading = true);
    
    final photoProvider = context.read<PhotoProvider>();
    final photo = await photoProvider.uploadPhoto(path);
    
    if (photo != null) {
      setState(() {
        _filteredPhotos = photoProvider.photos;
      });
      
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Photo uploaded successfully!')),
        );
      }
    }
    
    setState(() => _isLoading = false);
  }

  void _togglePhotoSelection(PhotoModel photo) {
    final photoProvider = context.read<PhotoProvider>();
    photoProvider.togglePhotoSelection(photo.id);
    
    setState(() {
      _selectedPhotos = photoProvider.selectedPhotos;
      _filteredPhotos = photoProvider.photos;
    });
  }

  Future<void> _saveSelectedPhotos() async {
    final photoProvider = context.read<PhotoProvider>();
    
    // Photos are already saved in the provider through selection
    // Just show success message and pop
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('${_selectedPhotos.length} photos selected!')),
      );
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [
          _buildFakeStatusBar(),
          _buildAppBar(),
          _buildSearchBar(),
          Expanded(
            child: _isLoading
                ? const Center(child: CircularProgressIndicator())
                : _filteredPhotos.isEmpty
                    ? _buildEmptyState()
                    : _buildPhotoGrid(),
          ),
          _buildBottomIndicator(),
        ],
      ),
    );
  }

  Widget _buildFakeStatusBar() {
    return Container(
      padding: const EdgeInsets.only(top: 12, left: 35, right: 25, bottom: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: const [
          Text("9:41", style: TextStyle(fontWeight: FontWeight.w900, fontSize: 15)),
          Row(
            children: [
              Icon(Icons.signal_cellular_alt, size: 18),
              SizedBox(width: 5),
              Icon(Icons.wifi, size: 18),
              SizedBox(width: 5),
              Icon(Icons.battery_full, size: 20),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildAppBar() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 5),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          IconButton(
            icon: const Icon(Icons.close, size: 28, color: Colors.black),
            onPressed: () {
              context.read<PhotoProvider>().clearSelection();
              Navigator.pop(context);
            },
          ),
          const Text(
            "Add Photos",
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          TextButton(
            onPressed: _saveSelectedPhotos,
            child: Text(
              "DONE (${_selectedPhotos.length})",
              style: const TextStyle(
                color: Color(0xFF00D1B2),
                fontWeight: FontWeight.bold,
                fontSize: 16,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSearchBar() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: TextField(
        controller: _searchController,
        onChanged: _filterPhotos,
        decoration: InputDecoration(
          hintText: 'Search photos...',
          prefixIcon: const Icon(Icons.search, color: Colors.grey),
          suffixIcon: _searchQuery.isNotEmpty
              ? IconButton(
                  icon: const Icon(Icons.clear, color: Colors.grey),
                  onPressed: () {
                    _searchController.clear();
                    _filterPhotos('');
                  },
                )
              : null,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: BorderSide(color: Colors.grey.shade300),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: BorderSide(color: Colors.grey.shade300),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: const BorderSide(color: Color(0xFF00D1B2)),
          ),
          contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        ),
      ),
    );
  }

  Widget _buildPhotoGrid() {
    return Consumer<PhotoProvider>(
      builder: (context, photoProvider, child) {
        final photos = _searchQuery.isEmpty 
            ? photoProvider.photos 
            : _filteredPhotos;
            
        return GridView.builder(
          padding: const EdgeInsets.all(2),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 3,
            crossAxisSpacing: 2,
            mainAxisSpacing: 2,
          ),
          itemCount: photos.length + 1,
          itemBuilder: (context, index) {
            if (index == 0) {
              return _buildTakePhotoButton();
            }
            var photo = photos[index - 1];
            return _buildSelectableImage(photo.path, photo.selected, photo.id);
          },
        );
      },
    );
  }

  Widget _buildTakePhotoButton() {
    return GestureDetector(
      onTap: () {
        _showPhotoSourceDialog();
      },
      child: Container(
        decoration: BoxDecoration(
          border: Border.all(color: const Color(0xFF00D1B2).withOpacity(0.3)),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: const [
            Icon(Icons.camera_alt, color: Color(0xFF00D1B2), size: 30),
            SizedBox(height: 5),
            Text(
              "Take Photo",
              style: TextStyle(
                color: Color(0xFF00D1B2),
                fontSize: 12,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showPhotoSourceDialog() {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return Container(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: Colors.grey.shade300,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              const SizedBox(height: 20),
              const Text(
                'Add Photo',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 20),
              ListTile(
                leading: const Icon(Icons.camera_alt, color: Color(0xFF00D1B2)),
                title: const Text('Take Photo'),
                onTap: () {
                  Navigator.pop(context);
                  _takePhoto();
                },
              ),
              ListTile(
                leading: const Icon(Icons.photo_library, color: Color(0xFF00D1B2)),
                title: const Text('Choose from Gallery'),
                onTap: () {
                  Navigator.pop(context);
                  _pickFromGallery();
                },
              ),
              const SizedBox(height: 20),
            ],
          ),
        );
      },
    );
  }

  Widget _buildSelectableImage(String path, bool isSelected, String photoId) {
    return GestureDetector(
      onTap: () {
        final photo = _filteredPhotos.firstWhere((p) => p.id == photoId);
        _togglePhotoSelection(photo);
      },
      child: Stack(
        children: [
          Positioned.fill(
            child: Image.asset(
              path,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) {
                return Container(
                  color: Colors.grey.shade200,
                  child: const Icon(Icons.image, color: Colors.grey),
                );
              },
            ),
          ),
          Positioned(
            top: 8,
            right: 8,
            child: Container(
              width: 24,
              height: 24,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: isSelected ? const Color(0xFF00D1B2) : Colors.transparent,
                border: Border.all(color: Colors.white, width: 2),
              ),
              child: isSelected
                  ? const Icon(Icons.check, color: Colors.white, size: 16)
                  : null,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.photo_library_outlined, size: 64, color: Colors.grey.shade400),
          const SizedBox(height: 16),
          Text(
            _searchQuery.isEmpty 
                ? 'No photos yet' 
                : 'No photos found for "$_searchQuery"',
            style: TextStyle(fontSize: 16, color: Colors.grey.shade600),
          ),
          const SizedBox(height: 8),
          if (_searchQuery.isEmpty)
            ElevatedButton.icon(
              onPressed: _showPhotoSourceDialog,
              icon: const Icon(Icons.add_a_photo),
              label: const Text('Add Photos'),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF00D1B2),
                foregroundColor: Colors.white,
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildBottomIndicator() {
    return Container(
      height: 5,
      width: 140,
      margin: const EdgeInsets.only(bottom: 8),
      decoration: BoxDecoration(
        color: Colors.black,
        borderRadius: BorderRadius.circular(10),
      ),
    );
  }
}
