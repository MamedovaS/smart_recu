/// Human readable mode of the recuperator for a fan speed in percent.
String speedMode(int speed) {
  if (speed == 0) {
    return 'Off';
  }
  if (speed <= 30) {
    return 'Eco';
  }
  if (speed <= 70) {
    return 'Normal';
  }
  return 'Boost';
}
