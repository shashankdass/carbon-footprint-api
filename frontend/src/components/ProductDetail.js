import React, { useState, useEffect } from 'react';
import { useParams } from 'react-router-dom';
import { 
  Box, 
  Typography, 
  Card, 
  CardContent, 
  Grid, 
  Paper, 
  CircularProgress, 
  Alert,
  Chip,
  Divider,
  Accordion,
  AccordionSummary,
  AccordionDetails,
  List,
  ListItem,
  ListItemText,
  Table,
  TableBody,
  TableCell,
  TableContainer,
  TableHead,
  TableRow
} from '@mui/material';
import { 
  ExpandMore, 
  Nature, 
  TrendingUp, 
  Science,
  Assessment,
  Lightbulb
} from '@mui/icons-material';
import { PieChart, Pie, Cell, BarChart, Bar, XAxis, YAxis, CartesianGrid, Tooltip, Legend, ResponsiveContainer } from 'recharts';
import axios from 'axios';
import { API_BASE_URL } from '../config/api';

const COLORS = ['#0088FE', '#00C49F', '#FFBB28', '#FF8042', '#8884D8'];

const ProductDetail = () => {
  const { id } = useParams();
  const [product, setProduct] = useState(null);
  const [loading, setLoading] = useState(true);
  const [error, setError] = useState('');

  useEffect(() => {
    fetchProductDetails();
  }, [id]);

  const fetchProductDetails = async () => {
    try {
      const response = await axios.get(`${API_BASE_URL}/products/${id}`);
      setProduct(response.data);
    } catch (err) {
      setError('Failed to load product details. Please try again.');
      console.error('Product fetch error:', err);
    } finally {
      setLoading(false);
    }
  };

  if (loading) {
    return (
      <Box sx={{ display: 'flex', justifyContent: 'center', alignItems: 'center', minHeight: '400px' }}>
        <CircularProgress />
      </Box>
    );
  }

  if (error) {
    return (
      <Alert severity="error" sx={{ mt: 2 }}>
        {error}
      </Alert>
    );
  }

  if (!product) {
    return (
      <Alert severity="warning" sx={{ mt: 2 }}>
        Product not found.
      </Alert>
    );
  }

  const lca = product.life_cycle_assessment;
  const alternatives = product.alternatives;

  // Prepare data for charts
  const lifecycleData = lca ? [
    { name: 'Raw Materials', value: lca.lifecycle_stages.raw_material_acquisition.impacts?.CO2_emissions_kg || 0 },
    { name: 'Manufacturing', value: lca.lifecycle_stages.manufacturing.impacts?.CO2_emissions_kg || 0 },
    { name: 'Distribution', value: lca.lifecycle_stages.distribution.impacts?.CO2_emissions_kg || 0 },
    { name: 'Use Phase', value: lca.lifecycle_stages.use_phase.impacts?.CO2_emissions_kg || 0 },
    { name: 'End of Life', value: lca.lifecycle_stages.end_of_life.impacts?.CO2_emissions_kg || 0 }
  ] : [];

  const impactData = lca ? [
    { name: 'CO₂ Emissions', value: lca.total_environmental_impacts.CO2_emissions_kg },
    { name: 'Water Use (L)', value: lca.total_environmental_impacts.water_use_liters },
    { name: 'Land Use (m²)', value: lca.total_environmental_impacts.land_use_m2 * 1000 }, // Scale for visibility
    { name: 'Waste (kg)', value: lca.total_environmental_impacts.waste_generated_kg * 100 } // Scale for visibility
  ] : [];

  const alternativesData = alternatives.map(alt => ({
    name: alt.name,
    co2: alt.co2_emissions_kg,
    improvement: alt.improvement_percentage
  }));

  return (
    <Box>
      {/* Product Header */}
      <Paper elevation={3} sx={{ p: 4, mb: 4, background: 'linear-gradient(135deg, #2e7d32 0%, #4caf50 100%)', color: 'white' }}>
        <Typography variant="h4" component="h1" gutterBottom>
          <Nature sx={{ mr: 2, verticalAlign: 'middle' }} />
          {product.product.name}
        </Typography>
        <Typography variant="h6" sx={{ mb: 2, opacity: 0.9 }}>
          {product.product.category}
        </Typography>
        <Typography variant="body1" sx={{ mb: 3, opacity: 0.8 }}>
          {product.product.description}
        </Typography>
        <Box sx={{ display: 'flex', gap: 2, flexWrap: 'wrap' }}>
          <Chip 
            label={`${product.product.carbon_footprint} kg CO₂`} 
            color="primary" 
            variant="filled"
            sx={{ backgroundColor: 'white', color: '#2e7d32' }}
          />
          <Chip 
            label={`${product.product.total_environmental_impact.water_use_liters} L Water`} 
            color="primary" 
            variant="filled"
            sx={{ backgroundColor: 'white', color: '#2e7d32' }}
          />
          <Chip 
            label={`${product.product.total_environmental_impact.land_use_m2} m² Land`} 
            color="primary" 
            variant="filled"
            sx={{ backgroundColor: 'white', color: '#2e7d32' }}
          />
        </Box>
      </Paper>

      <Grid container spacing={4}>
        {/* Life Cycle Assessment Overview */}
        <Grid item xs={12} md={8}>
          <Card sx={{ mb: 4 }}>
            <CardContent>
              <Typography variant="h5" component="h2" gutterBottom>
                <Science sx={{ mr: 1, verticalAlign: 'middle' }} />
                Life Cycle Assessment
              </Typography>
              
              {lca && (
                <>
                  {/* CO2 Emissions by Lifecycle Stage */}
                  <Typography variant="h6" gutterBottom sx={{ mt: 3 }}>
                    CO₂ Emissions by Lifecycle Stage
                  </Typography>
                  <Box sx={{ height: 300, mb: 4 }}>
                    <ResponsiveContainer width="100%" height="100%">
                      <PieChart>
                        <Pie
                          data={lifecycleData}
                          cx="50%"
                          cy="50%"
                          labelLine={false}
                          label={({ name, percent }) => `${name} ${(percent * 100).toFixed(0)}%`}
                          outerRadius={80}
                          fill="#8884d8"
                          dataKey="value"
                        >
                          {lifecycleData.map((entry, index) => (
                            <Cell key={`cell-${index}`} fill={COLORS[index % COLORS.length]} />
                          ))}
                        </Pie>
                        <Tooltip />
                      </PieChart>
                    </ResponsiveContainer>
                  </Box>

                  {/* Environmental Impact Comparison */}
                  <Typography variant="h6" gutterBottom>
                    Environmental Impact Overview
                  </Typography>
                  <Box sx={{ height: 300 }}>
                    <ResponsiveContainer width="100%" height="100%">
                      <BarChart data={impactData}>
                        <CartesianGrid strokeDasharray="3 3" />
                        <XAxis dataKey="name" />
                        <YAxis />
                        <Tooltip />
                        <Bar dataKey="value" fill="#4caf50" />
                      </BarChart>
                    </ResponsiveContainer>
                  </Box>
                </>
              )}
            </CardContent>
          </Card>

          {/* Detailed Lifecycle Stages */}
          {lca && (
            <Card>
              <CardContent>
                <Typography variant="h5" component="h2" gutterBottom>
                  <Assessment sx={{ mr: 1, verticalAlign: 'middle' }} />
                  Detailed Lifecycle Analysis
                </Typography>
                
                {Object.entries(lca.lifecycle_stages).map(([stage, data]) => (
                  <Accordion key={stage} sx={{ mb: 1 }}>
                    <AccordionSummary expandIcon={<ExpandMore />}>
                      <Typography variant="h6" sx={{ textTransform: 'capitalize' }}>
                        {stage.replace(/_/g, ' ')}
                      </Typography>
                    </AccordionSummary>
                    <AccordionDetails>
                      <Typography variant="body2" paragraph>
                        {data.description}
                      </Typography>
                      
                      {data.materials && (
                        <>
                          <Typography variant="subtitle2" gutterBottom>
                            Materials:
                          </Typography>
                          <List dense>
                            {data.materials.map((material, index) => (
                              <ListItem key={index}>
                                <ListItemText
                                  primary={`${material.name} - ${material.quantity}`}
                                  secondary={`Source: ${material.source}`}
                                />
                              </ListItem>
                            ))}
                          </List>
                        </>
                      )}
                      
                      {data.impacts && (
                        <>
                          <Typography variant="subtitle2" gutterBottom>
                            Environmental Impacts:
                          </Typography>
                          <TableContainer>
                            <Table size="small">
                              <TableBody>
                                {Object.entries(data.impacts).map(([impact, value]) => (
                                  <TableRow key={impact}>
                                    <TableCell>{impact.replace(/_/g, ' ')}</TableCell>
                                    <TableCell>{value}</TableCell>
                                  </TableRow>
                                ))}
                              </TableBody>
                            </Table>
                          </TableContainer>
                        </>
                      )}
                    </AccordionDetails>
                  </Accordion>
                ))}
              </CardContent>
            </Card>
          )}
        </Grid>

        {/* Sidebar */}
        <Grid item xs={12} md={4}>
          {/* Alternatives */}
          <Card sx={{ mb: 4 }}>
            <CardContent>
              <Typography variant="h6" gutterBottom>
                <TrendingUp sx={{ mr: 1, verticalAlign: 'middle' }} />
                Better Alternatives
              </Typography>
              
              {alternatives.length > 0 ? (
                <>
                  <Box sx={{ height: 300, mb: 3 }}>
                    <ResponsiveContainer width="100%" height="100%">
                      <BarChart data={alternativesData} layout="horizontal">
                        <CartesianGrid strokeDasharray="3 3" />
                        <XAxis type="number" />
                        <YAxis dataKey="name" type="category" width={80} />
                        <Tooltip />
                        <Bar dataKey="co2" fill="#ff9800" />
                      </BarChart>
                    </ResponsiveContainer>
                  </Box>
                  
                  {alternatives.map((alt) => (
                    <Box key={alt.id} sx={{ mb: 2, p: 2, border: '1px solid #e0e0e0', borderRadius: 1 }}>
                      <Typography variant="subtitle1" fontWeight="bold">
                        {alt.name}
                      </Typography>
                      <Typography variant="body2" color="text.secondary" sx={{ mb: 1 }}>
                        {alt.description}
                      </Typography>
                      <Box sx={{ display: 'flex', justifyContent: 'space-between', alignItems: 'center' }}>
                        <Typography variant="body2">
                          {alt.co2_emissions_kg} kg CO₂
                        </Typography>
                        <Chip
                          label={`${alt.improvement_percentage}% better`}
                          color="success"
                          size="small"
                        />
                      </Box>
                    </Box>
                  ))}
                </>
              ) : (
                <Typography variant="body2" color="text.secondary">
                  No alternatives found for this product.
                </Typography>
              )}
            </CardContent>
          </Card>

          {/* Recommendations */}
          {lca && lca.conclusion && (
            <Card>
              <CardContent>
                <Typography variant="h6" gutterBottom>
                  <Lightbulb sx={{ mr: 1, verticalAlign: 'middle' }} />
                  Recommendations
                </Typography>
                <Typography variant="body2" paragraph>
                  {lca.conclusion.summary}
                </Typography>
                <List dense>
                  {lca.conclusion.recommendations.map((rec, index) => (
                    <ListItem key={index} sx={{ py: 0.5 }}>
                      <ListItemText primary={`• ${rec}`} />
                    </ListItem>
                  ))}
                </List>
              </CardContent>
            </Card>
          )}
        </Grid>
      </Grid>
    </Box>
  );
};

export default ProductDetail; 