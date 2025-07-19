import React, { useState, useEffect } from 'react';
import { 
  Box, 
  Typography, 
  Card, 
  CardContent, 
  Button, 
  TextField,
  Grid,
  Paper,
  CircularProgress,
  Alert,
  Chip,
  Divider
} from '@mui/material';
import { useNavigate } from 'react-router-dom';
import { 
  QrCodeScanner, 
  Search, 
  TrendingUp, 
  Nature,
  Visibility
} from '@mui/icons-material';
import axios from 'axios';
import { API_BASE_URL } from '../config/api';

const ProductScanner = () => {
  const navigate = useNavigate();
  const [searchQuery, setSearchQuery] = useState('');
  const [products, setProducts] = useState([]);
  const [loading, setLoading] = useState(false);
  const [error, setError] = useState('');
  const [selectedProduct, setSelectedProduct] = useState(null);

  const handleSearch = async () => {
    if (!searchQuery.trim()) return;
    
    setLoading(true);
    setError('');
    
    try {
      const response = await axios.get(`${API_BASE_URL}/products/search`, {
        params: { q: searchQuery }
      });
      setProducts(response.data.products);
    } catch (err) {
      setError('Failed to search products. Please try again.');
      console.error('Search error:', err);
    } finally {
      setLoading(false);
    }
  };

  const handleProductSelect = async (productId) => {
    setLoading(true);
    setError('');
    
    try {
      const response = await axios.get(`${API_BASE_URL}/products/${productId}/scan`);
      setSelectedProduct(response.data);
    } catch (err) {
      setError('Failed to get product details. Please try again.');
      console.error('Product scan error:', err);
    } finally {
      setLoading(false);
    }
  };

  const handleKeyPress = (event) => {
    if (event.key === 'Enter') {
      handleSearch();
    }
  };

  const getCarbonFootprintColor = (co2) => {
    if (co2 <= 1) return 'success';
    if (co2 <= 2) return 'warning';
    return 'error';
  };

  const getCarbonFootprintLabel = (co2) => {
    if (co2 <= 1) return 'Low';
    if (co2 <= 2) return 'Medium';
    return 'High';
  };

  return (
    <Box>
      <Typography variant="h4" component="h1" gutterBottom>
        <QrCodeScanner sx={{ mr: 2, verticalAlign: 'middle' }} />
        Product Scanner
      </Typography>
      
      <Typography variant="body1" color="text.secondary" sx={{ mb: 4 }}>
        Search for products to see their carbon footprint and environmental impact
      </Typography>

      {/* Search Section */}
      <Paper elevation={2} sx={{ p: 3, mb: 4 }}>
        <Typography variant="h6" gutterBottom>
          Search Products
        </Typography>
        <Box sx={{ display: 'flex', gap: 2, alignItems: 'center' }}>
          <TextField
            fullWidth
            label="Enter product name or barcode"
            value={searchQuery}
            onChange={(e) => setSearchQuery(e.target.value)}
            onKeyPress={handleKeyPress}
            placeholder="e.g., Bamboo Toothbrush, 1234567890123"
          />
          <Button
            variant="contained"
            onClick={handleSearch}
            disabled={loading || !searchQuery.trim()}
            startIcon={loading ? <CircularProgress size={20} /> : <Search />}
          >
            Search
          </Button>
        </Box>
      </Paper>

      {error && (
        <Alert severity="error" sx={{ mb: 3 }}>
          {error}
        </Alert>
      )}

      {/* Search Results */}
      {products.length > 0 && (
        <Paper elevation={2} sx={{ p: 3, mb: 4 }}>
          <Typography variant="h6" gutterBottom>
            Search Results ({products.length})
          </Typography>
          <Grid container spacing={2}>
            {products.map((product) => (
              <Grid item xs={12} sm={6} md={4} key={product.id}>
                <Card 
                  sx={{ 
                    cursor: 'pointer',
                    '&:hover': { boxShadow: 4 }
                  }}
                  onClick={() => handleProductSelect(product.id)}
                >
                  <CardContent>
                    <Box sx={{ display: 'flex', alignItems: 'center', mb: 2 }}>
                      <Typography variant="h6" component="h3" sx={{ flexGrow: 1 }}>
                        {product.name}
                      </Typography>
                      <Chip
                        label={getCarbonFootprintLabel(product.carbon_footprint)}
                        color={getCarbonFootprintColor(product.carbon_footprint)}
                        size="small"
                      />
                    </Box>
                    <Typography variant="body2" color="text.secondary" gutterBottom>
                      {product.category}
                    </Typography>
                    <Typography variant="body2" color="text.secondary" sx={{ mb: 2 }}>
                      {product.description}
                    </Typography>
                    <Box sx={{ display: 'flex', alignItems: 'center', justifyContent: 'space-between' }}>
                      <Typography variant="body2">
                        <Nature sx={{ mr: 0.5, verticalAlign: 'middle', fontSize: 16 }} />
                        {product.carbon_footprint} kg CO₂
                      </Typography>
                      <Button
                        size="small"
                        startIcon={<Visibility />}
                        onClick={(e) => {
                          e.stopPropagation();
                          navigate(`/product/${product.id}`);
                        }}
                      >
                        View Details
                      </Button>
                    </Box>
                  </CardContent>
                </Card>
              </Grid>
            ))}
          </Grid>
        </Paper>
      )}

      {/* Selected Product Details */}
      {selectedProduct && (
        <Paper elevation={3} sx={{ p: 4 }}>
          <Typography variant="h5" component="h2" gutterBottom>
            <Nature sx={{ mr: 1, verticalAlign: 'middle' }} />
            Product Analysis
          </Typography>
          
          <Grid container spacing={4}>
            {/* Product Info */}
            <Grid item xs={12} md={6}>
              <Card>
                <CardContent>
                  <Typography variant="h6" gutterBottom>
                    {selectedProduct.product.name}
                  </Typography>
                  <Typography variant="body2" color="text.secondary" gutterBottom>
                    Category: {selectedProduct.product.category}
                  </Typography>
                  <Typography variant="body2" color="text.secondary" sx={{ mb: 2 }}>
                    {selectedProduct.product.description}
                  </Typography>
                  
                  <Divider sx={{ my: 2 }} />
                  
                  <Typography variant="h6" gutterBottom>
                    Environmental Impact
                  </Typography>
                  <Box sx={{ display: 'flex', flexDirection: 'column', gap: 1 }}>
                    <Box sx={{ display: 'flex', justifyContent: 'space-between' }}>
                      <Typography variant="body2">CO₂ Emissions:</Typography>
                      <Typography variant="body2" fontWeight="bold">
                        {selectedProduct.product.carbon_footprint} kg CO₂
                      </Typography>
                    </Box>
                    <Box sx={{ display: 'flex', justifyContent: 'space-between' }}>
                      <Typography variant="body2">Water Use:</Typography>
                      <Typography variant="body2" fontWeight="bold">
                        {selectedProduct.product.total_environmental_impact.water_use_liters} L
                      </Typography>
                    </Box>
                    <Box sx={{ display: 'flex', justifyContent: 'space-between' }}>
                      <Typography variant="body2">Land Use:</Typography>
                      <Typography variant="body2" fontWeight="bold">
                        {selectedProduct.product.total_environmental_impact.land_use_m2} m²
                      </Typography>
                    </Box>
                  </Box>
                </CardContent>
              </Card>
            </Grid>

            {/* Alternatives */}
            <Grid item xs={12} md={6}>
              <Card>
                <CardContent>
                  <Typography variant="h6" gutterBottom>
                    <TrendingUp sx={{ mr: 1, verticalAlign: 'middle' }} />
                    Better Alternatives
                  </Typography>
                  {selectedProduct.alternatives.length > 0 ? (
                    selectedProduct.alternatives.map((alt, index) => (
                      <Box key={alt.id} sx={{ mb: 2, p: 2, border: '1px solid #e0e0e0', borderRadius: 1 }}>
                        <Typography variant="subtitle1" fontWeight="bold">
                          {alt.name}
                        </Typography>
                        <Typography variant="body2" color="text.secondary" sx={{ mb: 1 }}>
                          {alt.description}
                        </Typography>
                        <Box sx={{ display: 'flex', justifyContent: 'space-between', alignItems: 'center' }}>
                          <Typography variant="body2">
                            {alt.co2_emissions_kg} kg CO₂ ({alt.improvement_percentage}% better)
                          </Typography>
                          <Chip
                            label={`${alt.carbon_savings_percentage}% savings`}
                            color="success"
                            size="small"
                          />
                        </Box>
                      </Box>
                    ))
                  ) : (
                    <Typography variant="body2" color="text.secondary">
                      No alternatives found for this product.
                    </Typography>
                  )}
                </CardContent>
              </Card>
            </Grid>
          </Grid>

          <Box sx={{ mt: 3, textAlign: 'center' }}>
            <Button
              variant="contained"
              onClick={() => navigate(`/product/${selectedProduct.product.id}`)}
              startIcon={<Visibility />}
            >
              View Full Life Cycle Assessment
            </Button>
          </Box>
        </Paper>
      )}
    </Box>
  );
};

export default ProductScanner; 