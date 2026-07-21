<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>SecOps Gatekeeper Dashboard</title>
    <script src="https://cdn.tailwindcss.com"></script>
</head>
<body class="bg-gray-900 text-gray-100 font-sans antialiased min-h-screen flex flex-col">

    <header class="bg-gray-800 border-b border-gray-700 px-6 py-4 flex justify-between items-center shadow-md">
        <div class="flex items-center space-x-3">
            <span class="text-2xl">🛡️</span>
            <h1 class="text-xl font-bold tracking-wide uppercase text-indigo-400">SecOps Gatekeeper</h1>
        </div>
        <div class="flex items-center space-x-4">
            <span class="flex h-3 w-3 relative">
                <span class="animate-ping absolute inline-flex h-full w-full rounded-full bg-emerald-400 opacity-75"></span>
                <span class="relative inline-flex rounded-full h-3 w-3 bg-emerald-500"></span>
            </span>
            <span class="text-sm font-medium text-emerald-400">Pipeline Active</span>
        </div>
    </header>

    <main class="flex-grow p-8 max-w-7xl mx-auto w-full grid grid-cols-1 md:grid-cols-3 gap-6">
        <div class="bg-gray-800 border border-gray-700 rounded-xl p-6 shadow-sm flex flex-col justify-between">
            <div>
                <h2 class="text-lg font-semibold text-gray-300 border-b border-gray-700 pb-3 mb-4">🖥️ Environment Status</h2>
                <div class="space-y-4">
                    <div class="flex justify-between items-center bg-gray-900/50 p-3 rounded-lg">
                        <span class="text-gray-400 text-sm">Build Automation</span>
                        <span class="px-2 py-1 text-xs font-semibold bg-indigo-500/10 text-indigo-400 rounded border border-indigo-500/20">Maven 3.x</span>
                    </div>
                    <div class="flex justify-between items-center bg-gray-900/50 p-3 rounded-lg">
                        <span class="text-gray-400 text-sm">Orchestration Host</span>
                        <span class="px-2 py-1 text-xs font-semibold bg-blue-500/10 text-blue-400 rounded border border-blue-500/20">Jenkins Server</span>
                    </div>
                    <div class="flex justify-between items-center bg-gray-900/50 p-3 rounded-lg">
                        <span class="text-gray-400 text-sm">Target Container</span>
                        <span class="px-2 py-1 text-xs font-semibold bg-orange-500/10 text-orange-400 rounded border border-orange-500/20">Apache Tomcat</span>
                    </div>
                </div>
            </div>
            <div class="mt-6 pt-4 border-t border-gray-700">
                <p class="text-xs text-gray-500 italic">Host OS Architecture: Enterprise Linux Environment</p>
            </div>
        </div>

        <div class="bg-gray-800 border border-gray-700 rounded-xl p-6 shadow-sm md:col-span-2">
            <h2 class="text-lg font-semibold text-gray-300 border-b border-gray-700 pb-3 mb-4">🔍 Pre-Flight Security Gate</h2>
            
            <div class="p-4 bg-emerald-950/30 border border-emerald-500/20 rounded-xl flex items-start space-x-4 mb-6">
                <span class="text-2xl text-emerald-400 mt-1">✓</span>
                <div>
                    <h3 class="font-semibold text-emerald-400">Zero Vulnerabilities Found</h3>
                    <p class="text-sm text-gray-400 mt-1">The Gitleaks scanner evaluated the repository commit trail. Zero hardcoded secrets, private tokens, or cloud keys were exposed. The workspace remains validated.</p>
                </div>
            </div>

            <div class="space-y-3">
                <h3 class="text-sm font-semibold text-gray-400 uppercase tracking-wider">Automated Verification Trail</h3>
                <div class="font-mono text-xs bg-gray-950 p-4 rounded-xl border border-gray-800 text-gray-400 space-y-1 overflow-x-auto">
                    <p class="text-indigo-400">[INFO] Pulling codebase context from Git main branch...</p>
                    <p class="text-amber-400">[SCAN] Initializing Gitleaks secret verification sequence...</p>
                    <p class="text-emerald-400">[SUCCESS] Gitleaks: No leaked signatures matched default rulesets.</p>
                    <p class="text-gray-500">[BUILD] Forwarding clear payload artifacts to Maven compiler...</p>
                    <p class="text-emerald-400">[DEPLOY] Binary injected successfully to Tomcat context.</p>
                </div>
            </div>
        </div>
    </main>

    <footer class="bg-gray-800/50 border-t border-gray-700 text-center py-4 text-xs text-gray-500">
        SecOps Pipeline Project • Built with Linux, Git, Jenkins, Maven, and Tomcat
    </footer>
</body>
</html>