/* ===========================
   NAVIGATION JAVASCRIPT
   =========================== */

// Initialize navigation-specific functionality
document.addEventListener('DOMContentLoaded', function() {
    initializeSearchBar();
    initializeFilters();
    initializeMobileMenu();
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

// Mobile menu functionality
function initializeMobileMenu() {
    const mobileMenuToggle = document.getElementById('mobileMenuToggle');
    const mobileNav = document.getElementById('mobileNav');
    const mobileNavDropdownToggle = document.querySelector('.mobile-nav-dropdown-toggle');
    const menuDropdown = document.getElementById('menuDropdown');
    
    console.log('Initializing mobile menu...');
    console.log('Toggle button:', mobileMenuToggle);
    console.log('Mobile nav:', mobileNav);
    console.log('Dropdown toggle:', mobileNavDropdownToggle);
    console.log('Dropdown:', menuDropdown);
    
    // Toggle mobile menu visibility
    if (mobileMenuToggle) {
        mobileMenuToggle.addEventListener('click', function(e) {
            e.stopPropagation();
            console.log('Hamburger clicked');
            mobileMenuToggle.classList.toggle('active');
            
            if (mobileNav) {
                mobileNav.classList.toggle('active');
                console.log('Mobile nav active:', mobileNav.classList.contains('active'));
            }
        });
    }
    
    // Toggle menu dropdown
    if (mobileNavDropdownToggle) {
        mobileNavDropdownToggle.addEventListener('click', function(e) {
            e.preventDefault();
            e.stopPropagation();
            
            console.log('Menu dropdown toggle clicked');
            
            if (menuDropdown) {
                const isHidden = menuDropdown.classList.contains('hidden');
                console.log('Current hidden state:', isHidden);
                
                menuDropdown.classList.toggle('hidden');
                this.classList.toggle('active');
                
                console.log('New hidden state:', menuDropdown.classList.contains('hidden'));
                console.log('Dropdown content:', menuDropdown.innerHTML);
            }
        });
    }
    
    // Prevent closing menu when clicking inside dropdown
    if (menuDropdown) {
        menuDropdown.addEventListener('click', function(e) {
            e.stopPropagation();
        });
    }
    
    // Close menu when clicking on nav links (but not category links)
    if (mobileNav) {
        const mobileNavLinks = mobileNav.querySelectorAll('a.mobile-nav-link');
        mobileNavLinks.forEach(link => {
            link.addEventListener('click', function() {
                if (mobileMenuToggle) {
                    mobileMenuToggle.classList.remove('active');
                }
                mobileNav.classList.remove('active');
                
                // Reset dropdown
                if (menuDropdown) {
                    menuDropdown.classList.add('hidden');
                }
                if (mobileNavDropdownToggle) {
                    mobileNavDropdownToggle.classList.remove('active');
                }
            });
        });
        
        // Close menu when clicking on category items
        const mobileNavItems = mobileNav.querySelectorAll('a.mobile-nav-item');
        mobileNavItems.forEach(item => {
            item.addEventListener('click', function() {
                if (mobileMenuToggle) {
                    mobileMenuToggle.classList.remove('active');
                }
                mobileNav.classList.remove('active');
                
                // Reset dropdown
                if (menuDropdown) {
                    menuDropdown.classList.add('hidden');
                }
                if (mobileNavDropdownToggle) {
                    mobileNavDropdownToggle.classList.remove('active');
                }
            });
        });
    }
    
    // Close menu when clicking outside
    document.addEventListener('click', function(e) {
        if (mobileNav && !mobileNav.contains(e.target) && 
            mobileMenuToggle && !mobileMenuToggle.contains(e.target)) {
            mobileMenuToggle.classList.remove('active');
            mobileNav.classList.remove('active');
            
            if (menuDropdown) {
                menuDropdown.classList.add('hidden');
            }
            if (mobileNavDropdownToggle) {
                mobileNavDropdownToggle.classList.remove('active');
            }
        }
    });
}
