from robot.api.deco import keyword
from robot.libraries.BuiltIn import BuiltIn
from selenium import webdriver
from selenium.webdriver import ChromeOptions, EdgeOptions


class browser_manager:
    def __init__(self):
        self.builtin = BuiltIn()

    @keyword('Create Configured Webdriver')
    def create_configured_webdriver(self, browser='chrome', headless=False):
        browser = str(browser).lower()
        headless = str(headless).lower() in ('true', '1', 'yes') if not isinstance(headless, bool) else headless
        if browser == 'chrome':
            options = ChromeOptions()
            if headless:
                options.add_argument('--headless=new')
            options.add_argument('--disable-popup-blocking')
            options.add_argument('--safebrowsing-disable-download-protection')
            options.add_argument('--safebrowsing-disable-extension-blacklist')
            return webdriver.Chrome(options=options)
        if browser == 'edge':
            options = EdgeOptions()
            if headless:
                options.add_argument('--headless=new')
            return webdriver.Edge(options=options)
        raise ValueError(f'Unsupported browser: {browser}')

    @keyword('Open Configured Browser')
    def open_configured_browser(self, url, browser='chrome', headless=False, alias=None):
        sl = self.builtin.get_library_instance('SeleniumLibrary')
        driver = self.create_configured_webdriver(browser, headless)
        sl.register_driver(driver, alias=alias)
        driver.get(url)
        return driver
