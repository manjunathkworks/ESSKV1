Set-StrictMode -Version 3.0

class RuntimeConstants {

    ###############################################################
    # Framework Information
    ###############################################################

    static [string] $FrameworkName    = 'ESSK'
    static [string] $FrameworkVersion = '0.1.0'

    ###############################################################
    # Repository Directories
    ###############################################################

    static [string] $DocsDirectory      = 'docs'
    static [string] $GeneratorDirectory = 'generator'
    static [string] $ProfilesDirectory  = 'profiles'
    static [string] $TemplatesDirectory = 'templates'
    static [string] $SchemasDirectory   = 'schemas'
    static [string] $AssetsDirectory    = 'assets'
    static [string] $OutputDirectory    = 'output'
    static [string] $TestsDirectory     = 'tests'

    ###############################################################
    # Generator Directories
    ###############################################################

    static [string] $BootstrapDirectory = 'bootstrap'
    static [string] $CoreDirectory       = 'core'
    static [string] $LoggingDirectory    = 'logging'
    static [string] $ValidatorsDirectory = 'validators'
    static [string] $ServicesDirectory   = 'services'
    static [string] $ModelsDirectory     = 'models'
    static [string] $UtilsDirectory      = 'utils'
    static [string] $PipelineDirectory   = 'pipeline'

    ###############################################################
    # Repository Files
    ###############################################################

    static [string] $ReadmeFile          = 'README.md'
    static [string] $LicenseFile         = 'LICENSE'
    static [string] $ChangeLogFile       = 'CHANGELOG.md'
    static [string] $RoadmapFile         = 'ROADMAP.md'
    static [string] $ContributingFile    = 'CONTRIBUTING.md'
    static [string] $CodeOfConductFile   = 'CODE_OF_CONDUCT.md'
    static [string] $SecurityFile        = 'SECURITY.md'
    static [string] $VersionFile         = 'VERSION'

    ###############################################################
    # Module Files
    ###############################################################

    static [string] $ModuleManifest = 'ESSK.psd1'
    static [string] $ModuleRoot      = 'ESSK.psm1'

    ###############################################################
    # Supported File Extensions
    ###############################################################

    static [string] $PowerShellExtension = '.ps1'
    static [string] $JsonExtension       = '.json'
    static [string] $MarkdownExtension   = '.md'
    static [string] $YamlExtension       = '.yaml'

    ###############################################################
    # Text Encoding
    ###############################################################

    static [string] $Utf8Encoding = 'utf8'

    ###############################################################
    # Common Values
    ###############################################################

    static [string] $EmptyString = ''
    static [string] $Space        = ' '
    static [string] $NewLine      = "`n"

    ###############################################################
    # Boolean Text
    ###############################################################

    static [string] $TrueText  = 'True'
    static [string] $FalseText = 'False'

    ###############################################################
    # Exit Codes
    ###############################################################

    static [int] $Success          = 0
    static [int] $GeneralFailure   = 1
    static [int] $ValidationFailed = 2
    static [int] $ConfigurationError = 3
    static [int] $InternalError    = 99

    ###############################################################
    # Constructor
    ###############################################################

    RuntimeConstants() {
        throw [System.InvalidOperationException]::new(
            'RuntimeConstants is a static class and cannot be instantiated.'
        )
    }
}