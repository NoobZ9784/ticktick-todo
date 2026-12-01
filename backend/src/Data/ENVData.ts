import { type ENVs_TYPE } from "../Types/EnvTypes";

export const ALLOWED_ENVs = ["SERVER_PORT", "DB_HOST", "DB_PORT", "DB_USERNAME", "DB_PASSWORD", "DB_NAME"] as const;



export const LOADED_ENVs: Partial<Record<ENVs_TYPE, string>> = {};