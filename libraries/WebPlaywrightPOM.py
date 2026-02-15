"""
Web Playwright POM Library
Page Object Model implementation using Playwright for web automation.
"""


class WebPlaywrightPOM:
    """Base Page Object Model class for Playwright with Robot Framework support"""

    ROBOT_LIBRARY_SCOPE = "GLOBAL"

    def login_page(self) -> dict:
        """Return selectors for the login page
        
        Returns:
            Dictionary mapping element names to CSS/ID selectors
        """
        return {
            "username": "id=username",
            "password": "id=password",
            "submit": "css=button[type='submit']",
            "flash": "css=#flash",
            "logout": "css=a[href='/logout']",
            "error": "css=#flash.error",
            "success": "css=#flash.success",
        }

    def get_selector(self, element_name: str) -> str:
        """Get a selector for a specific element
        
        Args:
            element_name: Name of the element (must exist in page selectors)
            
        Returns:
            The selector string for the element
        """
        selectors = self.login_page()
        if element_name not in selectors:
            raise ValueError(f"Element '{element_name}' not found in login page selectors")
        return selectors[element_name]