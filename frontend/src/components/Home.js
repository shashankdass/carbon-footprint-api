import React from 'react';
import { 
  Box, 
  Typography, 
  Button, 
  Card, 
  CardContent, 
  Grid, 
  Paper,
  List,
  ListItem,
  ListItemIcon,
  ListItemText
} from '@mui/material';
import { useNavigate } from 'react-router-dom';
import { 
  QrCodeScanner, 
  Nature, 
  TrendingUp, 
  CheckCircle,
  Visibility,
  Lightbulb
} from '@mui/icons-material';

const Home = () => {
  const navigate = useNavigate();

  const features = [
    {
      icon: <QrCodeScanner color="primary" />,
      title: "Scan Products",
      description: "Scan any product barcode to instantly see its carbon footprint"
    },
    {
      icon: <Nature color="primary" />,
      title: "Environmental Impact",
      description: "Get detailed life cycle assessment reports with environmental metrics"
    },
    {
      icon: <TrendingUp color="primary" />,
      title: "Better Alternatives",
      description: "Discover eco-friendly alternatives with lower carbon footprints"
    },
    {
      icon: <CheckCircle color="primary" />,
      title: "Make Informed Choices",
      description: "Make environmentally conscious purchasing decisions"
    }
  ];

  const benefits = [
    "Reduce your carbon footprint",
    "Support sustainable products",
    "Learn about product life cycles",
    "Contribute to environmental protection"
  ];

  return (
    <Box>
      {/* Hero Section */}
      <Paper 
        elevation={3} 
        sx={{ 
          p: 6, 
          textAlign: 'center', 
          background: 'linear-gradient(135deg, #2e7d32 0%, #4caf50 100%)',
          color: 'white',
          mb: 4
        }}
      >
        <Typography variant="h3" component="h1" gutterBottom>
          Scan. Learn. Choose Better.
        </Typography>
        <Typography variant="h6" sx={{ mb: 4, opacity: 0.9 }}>
          Discover the environmental impact of products and find sustainable alternatives
        </Typography>
        <Button 
          variant="contained" 
          size="large" 
          onClick={() => navigate('/scan')}
          sx={{ 
            backgroundColor: 'white', 
            color: '#2e7d32',
            px: 4,
            py: 1.5,
            fontSize: '1.1rem',
            '&:hover': {
              backgroundColor: '#f5f5f5'
            }
          }}
        >
          Start Scanning
        </Button>
      </Paper>

      {/* Features Section */}
      <Typography variant="h4" component="h2" gutterBottom sx={{ mb: 3 }}>
        How It Works
      </Typography>
      <Grid container spacing={3} sx={{ mb: 4 }}>
        {features.map((feature, index) => (
          <Grid item xs={12} sm={6} md={3} key={index}>
            <Card sx={{ height: '100%', textAlign: 'center' }}>
              <CardContent>
                <Box sx={{ mb: 2 }}>
                  {feature.icon}
                </Box>
                <Typography variant="h6" component="h3" gutterBottom>
                  {feature.title}
                </Typography>
                <Typography variant="body2" color="text.secondary">
                  {feature.description}
                </Typography>
              </CardContent>
            </Card>
          </Grid>
        ))}
      </Grid>

      {/* Benefits Section */}
      <Grid container spacing={4}>
        <Grid item xs={12} md={6}>
          <Paper elevation={2} sx={{ p: 3 }}>
            <Typography variant="h5" component="h3" gutterBottom>
              <Lightbulb color="primary" sx={{ mr: 1, verticalAlign: 'middle' }} />
              Why Use Carbon Footprint Scanner?
            </Typography>
            <List>
              {benefits.map((benefit, index) => (
                <ListItem key={index} sx={{ py: 0.5 }}>
                  <ListItemIcon>
                    <CheckCircle color="success" />
                  </ListItemIcon>
                  <ListItemText primary={benefit} />
                </ListItem>
              ))}
            </List>
          </Paper>
        </Grid>
        <Grid item xs={12} md={6}>
          <Paper elevation={2} sx={{ p: 3 }}>
            <Typography variant="h5" component="h3" gutterBottom>
              <Visibility color="primary" sx={{ mr: 1, verticalAlign: 'middle' }} />
              What You'll See
            </Typography>
            <Typography variant="body1" paragraph>
              Our comprehensive analysis includes:
            </Typography>
            <List dense>
              <ListItem>
                <ListItemText primary="• CO2 emissions throughout the product lifecycle" />
              </ListItem>
              <ListItem>
                <ListItemText primary="• Water usage and land impact" />
              </ListItem>
              <ListItem>
                <ListItemText primary="• Waste generation and disposal methods" />
              </ListItem>
              <ListItem>
                <ListItemText primary="• Sustainable alternative recommendations" />
              </ListItem>
              <ListItem>
                <ListItemText primary="• Detailed environmental impact categories" />
              </ListItem>
            </List>
          </Paper>
        </Grid>
      </Grid>
    </Box>
  );
};

export default Home; 