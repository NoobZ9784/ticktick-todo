import { ALLOWED_ENVs, LOADED_ENVs } from "../Data/ENVData";
import type { ENVs_TYPE } from "../Types/EnvTypes";

const loadAndVerifyEnv = (): void => {
    const missingEnvs: ENVs_TYPE[] = [];

    ALLOWED_ENVs.forEach((key: ENVs_TYPE) => {
        const val = process.env[key];
        if (val) LOADED_ENVs[key] = val;
        else missingEnvs.push(key);
    });

    if (missingEnvs.length) throw new Error(`Missing ENVs values : ${missingEnvs.join(", ")}`);
    else console.log("ENVs are loaded successfully.");
}

const getEnv = (key: ENVs_TYPE): string => {
    const val = LOADED_ENVs[key];
    if (val) return val;
    else throw new Error(`Trying to load ENV : ${key} but not found in LOADED_ENVs`);
}

const ENVService = { loadAndVerifyEnv, getEnv };
export default ENVService;