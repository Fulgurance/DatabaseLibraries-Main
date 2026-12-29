class Target < ISM::Software
    
    def configure
        super

        runLocalTool(name: "Configure",
                     arguments: "--prefix=/usr      \
                                 --disable-static    \
                                 --enable-fts{4,5}   \
                                 CPPFLAGS=\" -DSQLITE_ENABLE_COLUMN_METADATA=1   \
                                                -DSQLITE_ENABLE_UNLOCK_NOTIFY=1     \
                                                -DSQLITE_ENABLE_DBSTAT_VTAB=1       \
                                                -DSQLITE_SECURE_DELETE=1            \
                                                -DSQLITE_ENABLE_FTS3_TOKENIZER=1\"",
                     path: inSourceBuildPath)
    end
    
    def build
        super

        runMakeCommand(path: inSourceBuildPath)
    end
    
    def prepareInstallation
        super

        runMakeCommand( arguments:  "DESTDIR=#{stagedPath} install",
                    path:       inSourceBuildPath)
    end

end
