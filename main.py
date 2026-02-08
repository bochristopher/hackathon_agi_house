"""hackathon_agi_house - Main entry point."""

import os
from dotenv import load_dotenv

load_dotenv()


def main():
    print("hackathon_agi_house is running!")
    print(f"Environment: {'production' if os.getenv('ENV') == 'production' else 'development'}")
    # TODO: Build something awesome at AGI House!


if __name__ == "__main__":
    main()
