/* ===========================
   NAVIGATION JAVASCRIPT
   =========================== */

// Initialize navigation-specific functionality
document.addEventListener('DOMContentLoaded', function() {
    initializeSearchBar();
    initializeFilters();
});

// Search functionality
function initializeSearchBar() {
    const searchBtn = document.getElementById('searchBtn');
    const searchInput = document.getElementById('searchInput');
    const filterBtn = document.getElementById('filterBtn');
    
    if (searchBtn) {
        searchBtn.addEventListener('click', performSearch);
    }
    
    if (searchInput) {
        searchInput.addEventListener('keypress', function(e) {
            if (e.key === 'Enter') {
                performSearch();
            }
        });
        
        // Debounced live search
        searchInput.addEventListener('input', debounce(function() {
            if (this.value.length > 2) {
                // Could implement live search results here
            }
        }, 300));
    }
    
    if (filterBtn) {
        filterBtn.addEventListener('click', openFilters);
    }
}

function performSearch() {
    const searchInput = document.getElementById('searchInput');
    const query = searchInput.value.trim();
    
    if (query.length > 0) {
        window.location.href = `/urwibutso_exx/search.php?q=${encodeURIComponent(query)}`;
    }
}

function openFilters() {
    // Will be implemented on products page
    const filterModal = document.getElementById('filterModal');
    if (filterModal) {
        filterModal.classList.add('active');
        toggleBodyScroll(true);
    }
}

// Filter modal functionality
function initializeFilters() {
    const filterResetBtn = document.getElementById('filterResetBtn');
    const filterApplyBtn = document.getElementById('filterApplyBtn');
    const filterModal = document.getElementById('filterModal');
    const filterModalClose = document.querySelector('.filter-modal-close');
    
    if (filterResetBtn) {
        filterResetBtn.addEventListener('click', resetFilters);
    }
    
    if (filterApplyBtn) {
        filterApplyBtn.addEventListener('click', applyFilters);
    }
    
    if (filterModalClose) {
        filterModalClose.addEventListener('click', function() {
            filterModal.classList.remove('active');
            toggleBodyScroll(false);
        });
    }
}

function resetFilters() {
    // Reset all filter inputs
    document.querySelectorAll('.filter-input').forEach(input => {
        if (input.type === 'checkbox') {
            input.checked = false;
        } else if (input.type === 'range') {
            input.value = input.dataset.default || input.min;
        }
    });
    
    // Update price display if exists
    updatePriceDisplay();
}

function applyFilters() {
    // Collect filter values
    const filters = {
        categories: [],
        priceMin: null,
        priceMax: null,
        sort: 'popular'
    };
    
    // Get selected categories
    document.querySelectorAll('input[name="category"]:checked').forEach(checkbox => {
        filters.categories.push(checkbox.value);
    });
    
    // Get price range
    const priceMin = document.getElementById('priceMin');
    const priceMax = document.getElementById('priceMax');
    if (priceMin) filters.priceMin = priceMin.value;
    if (priceMax) filters.priceMax = priceMax.value;
    
    // Get sort option
    const sortSelect = document.getElementById('sortSelect');
    if (sortSelect) filters.sort = sortSelect.value;
    
    // Build query string
    const queryParams = new URLSearchParams();
    if (filters.categories.length > 0) {
        queryParams.set('categories', filters.categories.join(','));
    }
    if (filters.priceMin) queryParams.set('priceMin', filters.priceMin);
    if (filters.priceMax) queryParams.set('priceMax', filters.priceMax);
    if (filters.sort) queryParams.set('sort', filters.sort);
    
    // Navigate with filters
    window.location.href = `/urwibutso_exx/products.php?${queryParams.toString()}`;
}

function updatePriceDisplay() {
    const priceMinInput = document.getElementById('priceMin');
    const priceMaxInput = document.getElementById('priceMax');
    const priceMinDisplay = document.getElementById('priceMinDisplay');
    const priceMaxDisplay = document.getElementById('priceMaxDisplay');
    
    if (priceMinInput && priceMinDisplay) {
        priceMinDisplay.textContent = formatCurrency(priceMinInput.value);
    }
    
    if (priceMaxInput && priceMaxDisplay) {
        priceMaxDisplay.textContent = formatCurrency(priceMaxInput.value);
    }
}
