"""Extra Web Development courses for the demo catalog.

Keep the original three Web Development courses in generate_catalog_seed.py.
This module adds 21 more so the category has 24 courses in total.
"""

from __future__ import annotations

# (title, slug, category_name)
WEBDEV_EXTRA_COURSES: list[tuple[str, str, str]] = [
    ("React Fundamentals", "reactfundamentals", "webdev"),
    ("TypeScript for the Web", "typescriptweb", "webdev"),
    ("Next.js App Development", "nextjsapp", "webdev"),
    ("Node.js Backend Basics", "nodejsbackend", "webdev"),
    ("Responsive Web Design", "responsiveweb", "webdev"),
    ("CSS Grid and Flexbox", "cssgridflex", "webdev"),
    ("REST API Design", "restapidesign", "webdev"),
    ("Web Accessibility Basics", "webaccessibility", "webdev"),
    ("Vue.js Essentials", "vuejsessentials", "webdev"),
    ("PHP for Web Apps", "phpwebapps", "webdev"),
    ("Git for Web Developers", "gitwebdev", "webdev"),
    ("Bootstrap UI Toolkit", "bootstrapui", "webdev"),
    ("Tailwind CSS Practice", "tailwindcss", "webdev"),
    ("Express.js APIs", "expressjsapis", "webdev"),
    ("Web Performance Basics", "webperformance", "webdev"),
    ("Progressive Web Apps", "progressivewebapps", "webdev"),
    ("GraphQL for Frontends", "graphqlfrontends", "webdev"),
    ("Web Security Essentials", "websecurity", "webdev"),
    ("Sass and CSS Architecture", "sasscssarch", "webdev"),
    ("Webpack and Frontend Tooling", "frontendtooling", "webdev"),
    ("Full-Stack Web Projects", "fullstackweb", "webdev"),
]

# Five courses marked trending. Includes existing and new Web Development titles.
TRENDING_COURSE_SLUGS: tuple[str, ...] = (
    "htmlcss",
    "javascriptfoundations",
    "reactfundamentals",
    "typescriptweb",
    "nextjsapp",
)

# Per course: list of (question, level, [(option, is_answer), ...])
WEBDEV_EXTRA_QUESTIONS: dict[str, list[tuple[str, str, list[tuple[str, int]]]]] = {
    "reactfundamentals": [
        (
            "What is a React component?",
            "easy",
            [("A reusable UI building block", 1), ("A database table", 0), ("A CSS file only", 0)],
        ),
        (
            "Which hook stores local state in a function component?",
            "easy",
            [("useState", 1), ("useRoute", 0), ("useStyle", 0)],
        ),
        (
            "What does JSX let you write?",
            "easy",
            [("HTML-like markup in JavaScript", 1), ("SQL queries", 0), ("Binary assets", 0)],
        ),
        (
            "Props in React are used to do what?",
            "medium",
            [("Pass data into a component", 1), ("Compile TypeScript", 0), ("Open a network port", 0)],
        ),
        (
            "Which hook runs side effects after render?",
            "medium",
            [("useEffect", 1), ("useMemo only", 0), ("useId only", 0)],
        ),
    ],
    "typescriptweb": [
        (
            "TypeScript adds what to JavaScript?",
            "easy",
            [("Static types", 1), ("A new browser engine", 0), ("SQL support", 0)],
        ),
        (
            "Which keyword declares a typed variable?",
            "easy",
            [("let with a type annotation", 1), ("typedef only", 0), ("dim", 0)],
        ),
        (
            "What does an interface describe?",
            "easy",
            [("The shape of an object", 1), ("A CSS layout", 0), ("A DNS record", 0)],
        ),
        (
            "How do you mark a value that may be missing?",
            "medium",
            [("Use a union with undefined or optional ?", 1), ("Use the SQL NULL keyword", 0), ("Delete the variable", 0)],
        ),
        (
            "The TypeScript compiler typically outputs what?",
            "medium",
            [("JavaScript", 1), ("Machine code only", 0), ("HTML pages", 0)],
        ),
    ],
    "nextjsapp": [
        (
            "Next.js is a framework built on which library?",
            "easy",
            [("React", 1), ("Django", 0), ("Laravel", 0)],
        ),
        (
            "In the App Router, which folder holds routes?",
            "easy",
            [("app", 1), ("views-only", 0), ("sql", 0)],
        ),
        (
            "What does a Server Component run on?",
            "medium",
            [("The server", 1), ("Only the GPU", 0), ("A CSS preprocessor", 0)],
        ),
        (
            "Which file commonly defines a page UI in the App Router?",
            "easy",
            [("page.tsx", 1), ("index.php only", 0), ("style.css only", 0)],
        ),
        (
            "Static generation creates HTML at what time?",
            "medium",
            [("Build time", 1), ("Only when the user prints", 0), ("During DNS lookup", 0)],
        ),
    ],
    "nodejsbackend": [
        (
            "Node.js runs JavaScript where?",
            "easy",
            [("Outside the browser", 1), ("Only inside CSS", 0), ("On a GPU shader", 0)],
        ),
        (
            "Which module system is built into Node.js?",
            "easy",
            [("CommonJS and ES modules", 1), ("Only PHP includes", 0), ("Only SQL scripts", 0)],
        ),
        (
            "What does npm primarily manage?",
            "easy",
            [("JavaScript packages", 1), ("Linux users", 0), ("DNS zones", 0)],
        ),
        (
            "The event loop in Node.js is used for what?",
            "medium",
            [("Handling asynchronous I/O", 1), ("Drawing CSS grids", 0), ("Hashing passwords in HTML", 0)],
        ),
        (
            "Which object represents an incoming HTTP request?",
            "medium",
            [("req", 1), ("div", 0), ("canvas", 0)],
        ),
    ],
    "responsiveweb": [
        (
            "Responsive design adapts a layout to what?",
            "easy",
            [("Different screen sizes", 1), ("Only printer paper", 0), ("Database indexes", 0)],
        ),
        (
            "Which HTML tag sets the mobile viewport?",
            "easy",
            [("meta viewport", 1), ("link stylesheet only", 0), ("script src only", 0)],
        ),
        (
            "A CSS media query can change styles based on what?",
            "easy",
            [("Viewport width", 1), ("SQL table size", 0), ("Git branch name", 0)],
        ),
        (
            "Fluid images typically use which max-width?",
            "medium",
            [("100%", 1), ("1px", 0), ("auto only on print", 0)],
        ),
        (
            "Mobile-first CSS usually starts with which styles?",
            "medium",
            [("Small-screen defaults, then larger breakpoints", 1), ("Desktop-only rules", 0), ("Print styles only", 0)],
        ),
    ],
    "cssgridflex": [
        (
            "Flexbox is mainly used for layout in how many dimensions?",
            "easy",
            [("One dimension", 1), ("Three dimensions only", 0), ("No dimensions", 0)],
        ),
        (
            "CSS Grid is designed for what kind of layout?",
            "easy",
            [("Two-dimensional rows and columns", 1), ("Audio mixing", 0), ("SQL joins", 0)],
        ),
        (
            "Which property places items along the main axis in flexbox?",
            "medium",
            [("justify-content", 1), ("font-weight", 0), ("z-index only", 0)],
        ),
        (
            "Which property defines grid columns?",
            "easy",
            [("grid-template-columns", 1), ("flex-wrap", 0), ("float", 0)],
        ),
        (
            "gap in grid or flexbox controls what?",
            "medium",
            [("Space between items", 1), ("Font family", 0), ("Image format", 0)],
        ),
    ],
    "restapidesign": [
        (
            "REST APIs commonly exchange data in which format?",
            "easy",
            [("JSON", 1), ("BMP images only", 0), ("MIDI files", 0)],
        ),
        (
            "Which HTTP method typically creates a resource?",
            "easy",
            [("POST", 1), ("GET", 0), ("HEAD", 0)],
        ),
        (
            "A resource URL should identify what?",
            "easy",
            [("The thing being requested", 1), ("The CSS theme", 0), ("The monitor size", 0)],
        ),
        (
            "Which status code means a resource was created?",
            "medium",
            [("201", 1), ("404", 0), ("500", 0)],
        ),
        (
            "Idempotent methods can be repeated with what result?",
            "medium",
            [("The same intended effect", 1), ("A new database every time", 0), ("A closed TCP port", 0)],
        ),
    ],
    "webaccessibility": [
        (
            "WCAG is a set of guidelines for what?",
            "easy",
            [("Web accessibility", 1), ("SQL indexing", 0), ("GPU drivers", 0)],
        ),
        (
            "Alt text on an image helps whom?",
            "easy",
            [("People using screen readers", 1), ("Only search-engine bots for ads", 0), ("CSS compilers", 0)],
        ),
        (
            "Which element is best for a clickable action?",
            "easy",
            [("button", 1), ("div with no role", 0), ("span with no keyboard support", 0)],
        ),
        (
            "Sufficient color contrast mainly helps what?",
            "medium",
            [("Readability for more users", 1), ("Faster DNS", 0), ("Smaller ZIP files", 0)],
        ),
        (
            "Keyboard users need visible what?",
            "medium",
            [("Focus indicators", 1), ("Hidden skip links only", 0), ("Autoplaying video", 0)],
        ),
    ],
    "vuejsessentials": [
        (
            "Vue.js is used to build what?",
            "easy",
            [("User interfaces", 1), ("Linux kernels", 0), ("Disk partitions", 0)],
        ),
        (
            "Which directive binds an input to data in Vue?",
            "easy",
            [("v-model", 1), ("v-sql", 0), ("v-dns", 0)],
        ),
        (
            "A Vue single-file component typically uses which extension?",
            "easy",
            [(".vue", 1), (".exe", 0), (".iso", 0)],
        ),
        (
            "computed properties in Vue are used for what?",
            "medium",
            [("Derived values from reactive state", 1), ("Opening firewall ports", 0), ("Formatting hard drives", 0)],
        ),
        (
            "Which API creates a Vue 3 application instance?",
            "medium",
            [("createApp", 1), ("new SQL()", 0), ("document.write only", 0)],
        ),
    ],
    "phpwebapps": [
        (
            "PHP is commonly used for what on the web?",
            "easy",
            [("Server-side page and API logic", 1), ("GPU shaders", 0), ("Font rasterizing only", 0)],
        ),
        (
            "Which tag starts a PHP block?",
            "easy",
            [("<?php", 1), ("<script php>", 0), ("<%php%>", 0)],
        ),
        (
            "$_GET holds data from where?",
            "easy",
            [("The query string", 1), ("A CSS file", 0), ("A GPU buffer", 0)],
        ),
        (
            "Prepared statements mainly help prevent what?",
            "medium",
            [("SQL injection", 1), ("Slow fonts", 0), ("Broken image thumbnails", 0)],
        ),
        (
            "Sessions in PHP store data where across requests?",
            "medium",
            [("On the server, keyed by a session id", 1), ("Only in CSS variables", 0), ("In the monitor firmware", 0)],
        ),
    ],
    "gitwebdev": [
        (
            "Git is used to do what?",
            "easy",
            [("Track source code history", 1), ("Render CSS", 0), ("Host DNS", 0)],
        ),
        (
            "Which command creates a local copy of a remote repo?",
            "easy",
            [("git clone", 1), ("git paint", 0), ("git browse", 0)],
        ),
        (
            "A branch lets you do what?",
            "easy",
            [("Work on changes without altering the main line", 1), ("Delete the database", 0), ("Compile Sass", 0)],
        ),
        (
            "git commit records what?",
            "medium",
            [("A snapshot of staged changes", 1), ("A live production deploy only", 0), ("A browser cookie", 0)],
        ),
        (
            "A pull request is commonly used to do what?",
            "medium",
            [("Propose merging changes for review", 1), ("Format a disk", 0), ("Start a PHP server", 0)],
        ),
    ],
    "bootstrapui": [
        (
            "Bootstrap is primarily a what?",
            "easy",
            [("CSS and UI component toolkit", 1), ("Database engine", 0), ("Linux distro", 0)],
        ),
        (
            "Bootstrap's grid is based on how many columns?",
            "easy",
            [("12", 1), ("3", 0), ("100", 0)],
        ),
        (
            "Which class makes a Bootstrap button look primary?",
            "easy",
            [("btn-primary", 1), ("sql-primary", 0), ("php-main", 0)],
        ),
        (
            "Responsive Bootstrap columns use prefixes such as what?",
            "medium",
            [("col-md-", 1), ("grid-sql-", 0), ("php-col-", 0)],
        ),
        (
            "Bootstrap JavaScript components often need which library historically?",
            "medium",
            [("A DOM helper such as Popper for some widgets", 1), ("A GPU driver", 0), ("A DNS server", 0)],
        ),
    ],
    "tailwindcss": [
        (
            "Tailwind CSS is mainly what kind of framework?",
            "easy",
            [("Utility-first CSS", 1), ("A SQL database", 0), ("A PHP runtime", 0)],
        ),
        (
            "Utility classes in Tailwind typically map to what?",
            "easy",
            [("Single-purpose styles", 1), ("Database tables", 0), ("Git commits", 0)],
        ),
        (
            "Which class sets display to flex?",
            "easy",
            [("flex", 1), ("display-sql", 0), ("php-flex", 0)],
        ),
        (
            "Responsive variants in Tailwind often use prefixes like what?",
            "medium",
            [("md:", 1), ("sql:", 0), ("dns:", 0)],
        ),
        (
            "Purging or content scanning in Tailwind is used to do what?",
            "medium",
            [("Drop unused CSS from the build", 1), ("Delete user accounts", 0), ("Reindex MySQL", 0)],
        ),
    ],
    "expressjsapis": [
        (
            "Express.js is a framework for which runtime?",
            "easy",
            [("Node.js", 1), ("The browser CSS engine", 0), ("MariaDB only", 0)],
        ),
        (
            "Which method registers a GET route?",
            "easy",
            [("app.get", 1), ("app.css", 0), ("app.sql", 0)],
        ),
        (
            "Middleware in Express runs when?",
            "medium",
            [("During the request-response cycle", 1), ("Only at image export", 0), ("Only during DNS lookup", 0)],
        ),
        (
            "req.params typically holds what?",
            "easy",
            [("Route path parameters", 1), ("CSS variables", 0), ("GPU textures", 0)],
        ),
        (
            "res.json is used to send what?",
            "medium",
            [("A JSON response", 1), ("A PNG file only", 0), ("A SQL dump only", 0)],
        ),
    ],
    "webperformance": [
        (
            "Largest Contentful Paint measures what?",
            "medium",
            [("When the main content likely appeared", 1), ("SQL query count", 0), ("Git clone speed", 0)],
        ),
        (
            "Compressing images mainly helps what?",
            "easy",
            [("Reduce download size", 1), ("Increase DNS TTL", 0), ("Change the PHP version", 0)],
        ),
        (
            "A CDN is used to do what?",
            "easy",
            [("Serve assets from locations closer to users", 1), ("Compile TypeScript", 0), ("Hash passwords", 0)],
        ),
        (
            "Lazy-loading images delays loading until when?",
            "easy",
            [("They are near the viewport", 1), ("The database is dropped", 0), ("The user logs out", 0)],
        ),
        (
            "Minifying CSS and JS removes what?",
            "medium",
            [("Unneeded whitespace and comments", 1), ("All HTML tags", 0), ("The database schema", 0)],
        ),
    ],
    "progressivewebapps": [
        (
            "A Progressive Web App can be installed from where?",
            "easy",
            [("The browser", 1), ("Only an app store binary", 0), ("A SQL client", 0)],
        ),
        (
            "A service worker can cache what?",
            "easy",
            [("Assets and responses for offline use", 1), ("GPU drivers", 0), ("Linux kernel modules", 0)],
        ),
        (
            "The web app manifest describes what?",
            "easy",
            [("Name, icons, and display mode", 1), ("SQL indexes", 0), ("Git remotes", 0)],
        ),
        (
            "HTTPS is required for service workers because of what?",
            "medium",
            [("Security of intercepted network requests", 1), ("Faster CSS", 0), ("Smaller fonts", 0)],
        ),
        (
            "PWAs aim to feel like what?",
            "medium",
            [("Native apps while remaining on the web", 1), ("Desktop compilers", 0), ("Email servers", 0)],
        ),
    ],
    "graphqlfrontends": [
        (
            "GraphQL lets a client request what?",
            "easy",
            [("Exactly the fields it needs", 1), ("Only entire SQL dumps", 0), ("Only CSS files", 0)],
        ),
        (
            "A GraphQL query is typically sent to how many endpoints?",
            "easy",
            [("One", 1), ("One per HTML tag", 0), ("None", 0)],
        ),
        (
            "The GraphQL schema defines what?",
            "medium",
            [("Types and available operations", 1), ("CSS breakpoints", 0), ("Disk partitions", 0)],
        ),
        (
            "A mutation in GraphQL is used to do what?",
            "easy",
            [("Change data", 1), ("Only read a stylesheet", 0), ("Restart MariaDB", 0)],
        ),
        (
            "Over-fetching means the client received what?",
            "medium",
            [("More data than it needed", 1), ("No network at all", 0), ("A missing HTML doctype", 0)],
        ),
    ],
    "websecurity": [
        (
            "XSS attacks inject what into a page?",
            "easy",
            [("Untrusted script", 1), ("A larger thumbnail", 0), ("A Git tag", 0)],
        ),
        (
            "CSRF tricks a browser into doing what?",
            "medium",
            [("Sending an unwanted authenticated request", 1), ("Installing a font", 0), ("Resizing an image", 0)],
        ),
        (
            "Content Security Policy helps restrict what?",
            "medium",
            [("Which scripts and resources a page may load", 1), ("SQL table names", 0), ("Monitor refresh rate", 0)],
        ),
        (
            "HttpOnly cookies cannot be read by what?",
            "easy",
            [("JavaScript in the page", 1), ("The HTTP server", 0), ("MariaDB", 0)],
        ),
        (
            "Escaping output mainly prevents what?",
            "easy",
            [("Injected markup or script from running", 1), ("Slow DNS", 0), ("Missing favicons", 0)],
        ),
    ],
    "sasscssarch": [
        (
            "Sass is a what for CSS?",
            "easy",
            [("Preprocessor", 1), ("Database", 0), ("Web server", 0)],
        ),
        (
            "Sass variables store what?",
            "easy",
            [("Reusable values such as colors", 1), ("SQL rows", 0), ("Git remotes", 0)],
        ),
        (
            "Nesting in Sass lets you write what?",
            "easy",
            [("Selectors inside parent selectors", 1), ("PHP classes only", 0), ("Linux users", 0)],
        ),
        (
            "A mixin in Sass is used to do what?",
            "medium",
            [("Reuse a block of styles", 1), ("Open a TCP port", 0), ("Compile TypeScript", 0)],
        ),
        (
            "Partials in Sass help organize CSS how?",
            "medium",
            [("Split styles into smaller files", 1), ("Replace HTML", 0), ("Host DNS", 0)],
        ),
    ],
    "frontendtooling": [
        (
            "Webpack is commonly used to do what?",
            "easy",
            [("Bundle JavaScript and assets", 1), ("Host a database", 0), ("Render PDFs only", 0)],
        ),
        (
            "An entry point in a bundler is what?",
            "easy",
            [("The starting module of the build", 1), ("A SQL primary key", 0), ("A DNS record", 0)],
        ),
        (
            "Loaders in Webpack transform what?",
            "medium",
            [("Files such as CSS or TypeScript", 1), ("Linux users", 0), ("Monitor firmware", 0)],
        ),
        (
            "Source maps help developers do what?",
            "medium",
            [("Debug original source from bundled code", 1), ("Encrypt cookies", 0), ("Resize disks", 0)],
        ),
        (
            "A production build typically does what to assets?",
            "easy",
            [("Minifies and optimizes them", 1), ("Deletes the HTML", 0), ("Disables HTTPS", 0)],
        ),
    ],
    "fullstackweb": [
        (
            "A full-stack web app includes which layers?",
            "easy",
            [("Frontend, backend, and data storage", 1), ("Only CSS", 0), ("Only DNS", 0)],
        ),
        (
            "The frontend typically runs where?",
            "easy",
            [("In the browser", 1), ("Only inside MariaDB", 0), ("On a printer", 0)],
        ),
        (
            "The backend is responsible for what?",
            "easy",
            [("Business logic and data access", 1), ("Drawing pixels only", 0), ("Choosing a font size only", 0)],
        ),
        (
            "An API in a full-stack app connects what?",
            "medium",
            [("The client and the server", 1), ("Two CSS files", 0), ("A keyboard and a mouse", 0)],
        ),
        (
            "Authentication in a web app verifies what?",
            "medium",
            [("Who the user is", 1), ("The monitor brand", 0), ("The CSS preprocessor", 0)],
        ),
    ],
}
