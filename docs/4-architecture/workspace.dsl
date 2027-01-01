workspace "Tutoring Marketplace" "A platform where learners find tutors and request lessons." {

    model {
        learner = person "Learner" "Finds tutors and requests lessons."
        tutor = person "Tutor" "Publishes availability and manages lesson requests."

        tutoringMarketplace = softwareSystem "Tutoring Marketplace" "Helps learners find tutors, request lessons, and track lesson status." {
            webApp = container "Web App" "Browser interface for searching tutors, choosing time slots, and managing lessons." "HTML, JavaScript" "Browser"
            api = container "API" "Applies booking rules, manages lesson status, and retries video-room creation." "Python"
            database = container "Database" "Stores profiles, availability, lessons, notifications, and pending retry jobs." "SQLite" "Database"

            webApp -> api "Sends requests and displays results" "JSON/HTTPS"
            api -> database "Reads and writes marketplace data" "SQL"
        }

        videoCallService = softwareSystem "Video-call Service" "Creates meeting rooms for lessons." "External"

        learner -> webApp "Searches for tutors and requests lessons" "HTTPS"
        tutor -> webApp "Publishes availability and manages lessons" "HTTPS"
        api -> videoCallService "Creates meeting rooms and retries failed requests" "HTTPS"
    }

    views {
        systemContext tutoringMarketplace "context" {
            include *
            autolayout lr
        }
        container tutoringMarketplace "containers" {
            include *
            autolayout lr
        }
        styles {
            element "Person" {
                shape Person
                background #08427b
                color #ffffff
            }
            element "Software System" {
                background #1168bd
                color #ffffff
            }
            element "External" {
                background #8a8a8a
                color #ffffff
            }
            element "Container" {
                background #438dd5
                color #ffffff
            }
            element "Database" {
                shape Cylinder
            }
            element "Browser" {
                shape WebBrowser
            }
        }
    }
}
