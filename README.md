# Carbon Footprint Scanner

A comprehensive web application that allows users to scan products and view their carbon footprint and environmental impact data. The application provides detailed Life Cycle Assessment (LCA) reports and suggests better alternatives for sustainable choices.

## Features

- **Product Scanning**: Search and scan products to view their environmental impact
- **Life Cycle Assessment**: Detailed analysis of product environmental impact across all lifecycle stages
- **Alternative Suggestions**: Find better, more sustainable alternatives to scanned products
- **Interactive Charts**: Visual representation of environmental data using charts and graphs
- **Minimalistic UI**: Clean, modern interface built with Material-UI
- **Comprehensive Data**: CO₂ emissions, water usage, land use, and waste generation metrics

## Technology Stack

### Backend
- **Ruby on Rails 8.0** - API framework
- **PostgreSQL** - Database
- **JWT** - Authentication (ready for future implementation)
- **RSpec** - Testing framework
- **Kaminari** - Pagination

### Frontend
- **React 18** - Frontend framework
- **Material-UI** - UI component library
- **React Router** - Navigation
- **Recharts** - Data visualization
- **Axios** - HTTP client

## Project Structure

```
carbon-footprint-api/
├── app/
│   ├── controllers/api/v1/
│   │   ├── products_controller.rb
│   │   ├── life_cycle_assessments_controller.rb
│   │   └── alternative_products_controller.rb
│   ├── models/
│   │   ├── product.rb
│   │   ├── life_cycle_assessment.rb
│   │   ├── alternative_product.rb
│   │   └── scan_history.rb
│   └── services/
│       └── sample_data_generator.rb
├── frontend/
│   ├── src/
│   │   ├── components/
│   │   │   ├── Header.js
│   │   │   ├── Home.js
│   │   │   ├── ProductScanner.js
│   │   │   └── ProductDetail.js
│   │   └── App.js
│   └── package.json
└── README.md
```

## API Endpoints

### Products
- `GET /api/v1/products` - List all products with pagination
- `GET /api/v1/products/:id` - Get product details
- `GET /api/v1/products/:id/scan` - Scan product and record history
- `GET /api/v1/products/search` - Search products by name or barcode

### Life Cycle Assessments
- `GET /api/v1/life_cycle_assessments/:id` - Get LCA details
- `GET /api/v1/life_cycle_assessments/by_product` - Get LCA by product ID

### Alternative Products
- `GET /api/v1/alternative_products` - List alternatives (optionally filtered by product)
- `GET /api/v1/alternative_products/by_category` - Get alternatives by category
- `GET /api/v1/alternative_products/best_alternatives` - Get best alternatives

## Installation and Setup

### Prerequisites
- Ruby 3.0+
- Node.js 16+
- PostgreSQL
- Rails 8.0

### Backend Setup

1. **Clone the repository**
   ```bash
   git clone <repository-url>
   cd carbon-footprint-api
   ```

2. **Install Ruby dependencies**
   ```bash
   bundle install
   ```

3. **Set up the database**
   ```bash
   rails db:create
   rails db:migrate
   rails db:seed
   ```

4. **Start the Rails server**
   ```bash
   rails server
   ```
   The API will be available at `http://localhost:3000`

### Frontend Setup

1. **Navigate to the frontend directory**
   ```bash
   cd frontend
   ```

2. **Install Node.js dependencies**
   ```bash
   npm install
   ```

3. **Start the React development server**
   ```bash
   npm start
   ```
   The frontend will be available at `http://localhost:3001`

## Sample Data

The application comes with sample data including:

- **Bamboo Toothbrush** - Low carbon footprint personal care item
- **Plastic Water Bottle** - High impact single-use item
- **Organic Cotton T-Shirt** - Textile with significant water usage
- **Aluminum Coffee Cup** - Reusable item with good recyclability
- **LED Light Bulb** - Energy-efficient electronics

Each product includes:
- Complete Life Cycle Assessment data
- Environmental impact metrics
- Alternative product suggestions
- Detailed lifecycle stage analysis

## Usage

1. **Home Page**: Learn about the application and its features
2. **Product Scanner**: Search for products by name or barcode
3. **Product Details**: View comprehensive environmental impact data
4. **Alternative Suggestions**: Discover better, more sustainable options

## Environmental Impact Categories

The application tracks multiple environmental impact categories:

- **CO₂ Emissions**: Global warming potential in kg CO₂ equivalent
- **Water Use**: Total water consumption in liters
- **Land Use**: Land area required in square meters
- **Waste Generation**: Waste produced in kilograms
- **Eutrophication**: Water pollution potential
- **Acidification**: Air pollution potential
- **Human Toxicity**: Health impact assessment

## Lifecycle Stages Analyzed

1. **Raw Material Acquisition**: Material extraction and processing
2. **Manufacturing**: Production and assembly processes
3. **Distribution**: Transportation and logistics
4. **Use Phase**: Product usage and maintenance
5. **End of Life**: Disposal, recycling, or composting

## Contributing

1. Fork the repository
2. Create a feature branch (`git checkout -b feature/amazing-feature`)
3. Commit your changes (`git commit -m 'Add some amazing feature'`)
4. Push to the branch (`git push origin feature/amazing-feature`)
5. Open a Pull Request

## Testing

### Backend Tests
```bash
bundle exec rspec
```

### Frontend Tests
```bash
cd frontend
npm test
```

## Future Enhancements

- [ ] Barcode scanning with camera integration
- [ ] User authentication and personal scan history
- [ ] Product comparison tools
- [ ] Environmental impact calculators
- [ ] Integration with external product databases
- [ ] Mobile application
- [ ] Social sharing features
- [ ] Carbon offset recommendations

## License

This project is licensed under the MIT License - see the LICENSE file for details.

## Acknowledgments

- Sample LCA data based on industry standards and research
- Material-UI for the beautiful component library
- Recharts for data visualization capabilities
- Rails community for the excellent framework
