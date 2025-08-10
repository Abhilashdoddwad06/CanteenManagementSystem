// Function to update individual item total and grand total
function updateTotal(checkbox, price) {
    var row = checkbox.parentNode.parentNode;
    var quantityInput = row.querySelector('input[type="number"]');
    var totalCell = row.querySelector('.item-total');
    
    if (checkbox.checked) {
        var quantity = parseInt(quantityInput.value) || 1;
        var total = price * quantity;
        totalCell.textContent = '₹' + total.toFixed(2);
    } else {
        totalCell.textContent = '₹0';
    }
    
    updateGrandTotal();
}

// Function to update grand total
function updateGrandTotal() {
    var grandTotal = 0;
    var checkboxes = document.querySelectorAll('input[name="foodIds"]:checked');
    
    checkboxes.forEach(function(checkbox) {
        var row = checkbox.parentNode.parentNode;
        var quantityInput = row.querySelector('input[type="number"]');
        var quantity = parseInt(quantityInput.value) || 1;
        var price = parseFloat(checkbox.getAttribute('data-price')) || 0;
        
        // Get price from onclick attribute if data-price not available
        if (price === 0) {
            var onchangeAttr = checkbox.getAttribute('onchange');
            if (onchangeAttr) {
                var priceMatch = onchangeAttr.match(/updateTotal\(this,\s*(\d+(?:\.\d+)?)\)/);
                if (priceMatch) {
                    price = parseFloat(priceMatch[1]);
                }
            }
        }
        
        grandTotal += price * quantity;
    });
    
    var grandTotalElement = document.getElementById('grandTotal');
    if (grandTotalElement) {
        grandTotalElement.textContent = grandTotal.toFixed(2);
    }
}

// Function to handle quantity change
function updateTotal(row, price) {
    var checkbox = row.querySelector('input[type="checkbox"]');
    var quantityInput = row.querySelector('input[type="number"]');
    var totalCell = row.querySelector('.item-total');
    
    if (checkbox && checkbox.checked) {
        var quantity = parseInt(quantityInput.value) || 1;
        var total = price * quantity;
        totalCell.textContent = '₹' + total.toFixed(2);
    } else {
        totalCell.textContent = '₹' + price.toFixed(2);
    }
    
    updateGrandTotal();
}

// Initialize page when DOM is loaded
document.addEventListener('DOMContentLoaded', function() {
    // Add event listeners for quantity changes
    var quantityInputs = document.querySelectorAll('input[type="number"]');
    quantityInputs.forEach(function(input) {
        input.addEventListener('change', function() {
            var row = this.parentNode.parentNode;
            var checkbox = row.querySelector('input[type="checkbox"]');
            if (checkbox && checkbox.checked) {
                // Trigger update
                var onchangeAttr = checkbox.getAttribute('onchange');
                if (onchangeAttr) {
                    var priceMatch = onchangeAttr.match(/updateTotal\(this,\s*(\d+(?:\.\d+)?)\)/);
                    if (priceMatch) {
                        var price = parseFloat(priceMatch[1]);
                        updateTotal(checkbox, price);
                    }
                }
            }
        });
    });
});
