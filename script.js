const container = document.getElementById('product-container');

async function fetchProducts() {
    try {
        const response = await fetch('http://localhost:3000/api/products');
        const products = await response.json();
        renderProducts(products); 
    } catch (error) {
        console.error("Ошибка при получении данных:", error);
        container.innerHTML = "Ошибка загрузки данных с сервера. Проверь, запущен ли node server.js";
    }
}

function renderProducts(items) {
    container.innerHTML = '';
    items.forEach(p => {
        const card = document.createElement('div');
        card.className = 'product-card';
        
        if (p.ProductDiscountAmount > 15) card.classList.add('high-discount');
        if (p.ProductQuantityInStock === 0) card.classList.add('no-stock');

        const finalPrice = p.ProductCost * (1 - (p.ProductDiscountAmount || 0) / 100);

        card.innerHTML = `
            <div>
                <h3>${p.ProductName}</h3>
                <p>
                    ${p.ProductDiscountAmount > 0 ? `<span class="old-price">${p.ProductCost} ₽</span>` : ''}
                    <span class="current-price">${finalPrice} ₽</span>
                </p>
                <p>На складе: ${p.ProductQuantityInStock} шт.</p>
                <p><small>Артикул: ${p.ProductArticleNumber}</small></p>
            </div>
        `;
        container.appendChild(card);
    });
}

fetchProducts();