class Target < ISM::Software

    def prepare
        @buildDirectory = true
        super
    end

    def configure
        super

        runMesonCommand(arguments:  "setup --wrap-mode=nofallback --reconfigure                                                        \
                                    --prefix=/usr                                                               \
                                    --buildtype=release                                                         \
                                    -Dtap_tests=disabled                                                        \
                                    -Ddocs=disabled                                                             \
                                    -Ddocs_pdf=disabled                                                         \
                                    -Dgssapi=enabled                                                            \
                                    -Dsystemd=disabled                                                          \
                                    ..",
                        path:       buildPath)
    end

    def build
        super

        runNinjaCommand(path: buildPath)
    end

    def prepareInstallation
        super

        runNinjaCommand(arguments:      "install",
                        path:           buildPath,
                        environment:    {"DESTDIR" => "#{stagedPath}"})
    end

end
