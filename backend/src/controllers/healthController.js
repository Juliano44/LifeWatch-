import * as healthModel from '../models/healthModel.js';

// ---------------------------------------------------------------------
// Atividade
// ---------------------------------------------------------------------
export async function saveActivity(req, res, next) {
  try {
    const entry = await healthModel.upsertActivity(req.user.id, req.body);
    res.status(201).json({ activity: entry });
  } catch (error) {
    next(error);
  }
}

export async function getActivity(req, res, next) {
  try {
    const entry = await healthModel.getLatestActivity(req.user.id);
    res.json({ activity: entry });
  } catch (error) {
    next(error);
  }
}

// ---------------------------------------------------------------------
// Ciclo
// ---------------------------------------------------------------------
export async function saveCycle(req, res, next) {
  try {
    const entry = await healthModel.upsertCycle(req.user.id, req.body);
    res.status(201).json({ cycle: entry });
  } catch (error) {
    next(error);
  }
}

export async function getCycle(req, res, next) {
  try {
    const entry = await healthModel.getLatestCycle(req.user.id);
    res.json({ cycle: entry });
  } catch (error) {
    next(error);
  }
}

// ---------------------------------------------------------------------
// Áudio
// ---------------------------------------------------------------------
export async function saveAudio(req, res, next) {
  try {
    const entry = await healthModel.upsertAudio(req.user.id, req.body);
    res.status(201).json({ audio: entry });
  } catch (error) {
    next(error);
  }
}

export async function getAudio(req, res, next) {
  try {
    const entry = await healthModel.getLatestAudio(req.user.id);
    res.json({ audio: entry });
  } catch (error) {
    next(error);
  }
}

// ---------------------------------------------------------------------
// Frequência cardíaca
// ---------------------------------------------------------------------
export async function saveHeartRate(req, res, next) {
  try {
    const entry = await healthModel.upsertHeartRate(req.user.id, req.body);
    res.status(201).json({ heartRate: entry });
  } catch (error) {
    next(error);
  }
}

export async function getHeartRate(req, res, next) {
  try {
    const entry = await healthModel.getLatestHeartRate(req.user.id);
    res.json({ heartRate: entry });
  } catch (error) {
    next(error);
  }
}

// ---------------------------------------------------------------------
// Sono
// ---------------------------------------------------------------------
export async function saveSleep(req, res, next) {
  try {
    const entry = await healthModel.upsertSleep(req.user.id, req.body);
    res.status(201).json({ sleep: entry });
  } catch (error) {
    next(error);
  }
}

export async function getSleep(req, res, next) {
  try {
    const entry = await healthModel.getLatestSleep(req.user.id);
    res.json({ sleep: entry });
  } catch (error) {
    next(error);
  }
}

// ---------------------------------------------------------------------
// Estado emocional
// ---------------------------------------------------------------------
export async function saveEmotional(req, res, next) {
  try {
    const entry = await healthModel.upsertEmotional(req.user.id, req.body);
    res.status(201).json({ emotional: entry });
  } catch (error) {
    next(error);
  }
}

export async function getEmotional(req, res, next) {
  try {
    const entry = await healthModel.getLatestEmotional(req.user.id);
    res.json({ emotional: entry });
  } catch (error) {
    next(error);
  }
}

// ---------------------------------------------------------------------
// Resumo — agrega tudo, no formato que a tela "Resumo" do frontend espera
// ---------------------------------------------------------------------
export async function getSummary(req, res, next) {
  try {
    const userId = req.user.id;

    const [activity, cycle, audio, heartRate, sleep, emotional] = await Promise.all([
      healthModel.getLatestActivity(userId),
      healthModel.getLatestCycle(userId),
      healthModel.getLatestAudio(userId),
      healthModel.getLatestHeartRate(userId),
      healthModel.getLatestSleep(userId),
      healthModel.getLatestEmotional(userId),
    ]);

    res.json({ activity, cycle, audio, heartRate, sleep, emotional });
  } catch (error) {
    next(error);
  }
}

// ---------------------------------------------------------------------
// Tendências — histórico dos últimos N dias de atividade e batimentos
// ---------------------------------------------------------------------
export async function getTrends(req, res, next) {
  try {
    const userId = req.user.id;
    const days = Number(req.query.days) || 7;

    const [activityHistory, heartRateHistory] = await Promise.all([
      healthModel.getActivityHistory(userId, days),
      healthModel.getHeartRateHistory(userId, days),
    ]);

    res.json({
      activity: activityHistory.reverse(),
      heartRate: heartRateHistory.reverse(),
    });
  } catch (error) {
    next(error);
  }
}
