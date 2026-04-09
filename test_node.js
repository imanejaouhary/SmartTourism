
const fs = require('fs');

async function test() {
    const xmlText = fs.readFileSync('tourism_data.xml', 'utf8');
    const xsltText = fs.readFileSync('tourism.xsl', 'utf8');
    
    const result = { success: false, error: null, data: {} };
    
    try {
        // Parse XML
        const DOMParser = require('@xmldom/xmldom').DOMParser;
        const xpath = require('xpath');
        const xmlDoc = new DOMParser().parseFromString(xmlText, 'application/xml');
        
        result.data.xmlParsed = true;
        result.data.restaurants = xmlDoc.getElementsByTagName('restaurant').length;
        
        // Check for restaurants element
        const restaurantsElements = xpath.select("//restaurants", xmlDoc);
        result.data.restaurantsElement = restaurantsElements.length > 0;
        
        const restaurantNodes = xpath.select("//restaurant", xmlDoc);
        result.data.restaurantNodes = restaurantNodes.length;
        
        result.success = true;
    } catch (err) {
        result.error = err.message;
    }
    
    console.log(JSON.stringify(result, null, 2));
}

test();
