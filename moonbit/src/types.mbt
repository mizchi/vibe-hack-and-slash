// ブランド型の実装（Moonbitの正しい構文）
// Moonbitでは newtype は struct{} で実装する

///|
#derive(Eq, Show)
pub struct PlayerId {
  value : String
}

///|
#derive(Eq, Show)
pub struct ItemId {
  value : String
}

///|
#derive(Eq, Show, Hash)
pub struct SkillId {
  value : String
}

///|
#derive(Eq, Show)
pub struct MonsterId {
  value : String
}

///|
#derive(Eq, Show)
pub struct SessionId {
  value : String
}

// 数値型のブランド型

///|
#derive(Eq, Show)
pub struct Level {
  value : Int32
}

///|
#derive(Eq, Show)
pub struct Health {
  value : Int32
}

///|
#derive(Eq, Show)
pub struct Damage {
  value : Int32
}

///|
#derive(Eq, Show)
pub struct Mana {
  value : Int32
}

///|
#derive(Eq, Show)
pub struct Gold {
  value : Int32
}

///|
#derive(Eq, Show)
pub struct Experience {
  value : Int32
}

// 基本ステータス

///|
#derive(Eq, Show)
pub struct BaseStats {
  strength : Int32
  intelligence : Int32
  dexterity : Int32
  vitality : Int32
}

// 要素タイプ

///|
#derive(Eq, Show)
pub enum ElementType {
  Physical
  Arcane
  Fire
  Lightning
  Holy
}

// 要素耐性

///|
#derive(Eq, Show)
pub struct ElementResistance {
  physical : Double
  arcane : Double
  fire : Double
  lightning : Double
  holy : Double
}

// 要素倍率

///|
#derive(Eq, Show)
pub struct ElementModifier {
  physical : Double
  arcane : Double
  fire : Double
  lightning : Double
  holy : Double
}

// アイテムレアリティ

///|
#derive(Eq, Show)
pub enum ItemRarity {
  Common
  Magic
  Rare
  Legendary
}

// モディファイアタイプ

///|
#derive(Eq, Show)
pub enum ModifierType {
  IncreaseHealth(Int32)
  LifeSteal(Double)
  CriticalChance(Double)
  CriticalDamage(Double)
  IncreaseMana(Int32)
  ManaRegen(Int32)
  SkillPower(Double)
  IncreaseStrength(Int32)
  IncreaseIntelligence(Int32)
  IncreaseDexterity(Int32)
  IncreaseVitality(Int32)
  ElementResistance(ElementType, Double)
  ElementModifier(ElementType, Double)
}

// アイテムタイプ

///|
#derive(Eq, Show)
pub enum ItemType {
  Weapon
  Armor
  Accessory
}

// 武器タイプ

///|
#derive(Eq, Show)
pub enum WeaponType {
  Sword
  Axe
  Staff
  Bow
  Dagger
}

// アイテムタグ

///|
#derive(Eq, Show)
pub enum ItemTag {
  Sword
  Axe
  Staff
  Bow
  Dagger
  Helm
  Gloves
  Boots
  Belt
  Armor
  Ring
  Amulet
  Shield
}

// 装備スロット

///|
#derive(Eq, Show, Hash)
pub enum EquipmentSlot {
  MainHand
  OffHand
  Helm
  Armor
  Gloves
  Boots
  Belt
  Ring1
  Ring2
  Amulet
}

// プレイヤークラス

///|
#derive(Eq, Show)
pub enum PlayerClass {
  Warrior
  Mage
  Rogue
  Paladin
}

// 武器スケーリング

///|
#derive(Eq, Show)
pub struct WeaponScaling {
  strength : Double
  intelligence : Double
  dexterity : Double
}

// ベースアイテム

///|
#derive(Eq, Show)
pub struct BaseItem {
  id : ItemId
  name : String
  item_type : ItemType
  tags : Array[ItemTag]
  required_level : Level
  required_class : Array[PlayerClass]?
  base_modifiers : Array[ModifierType]
  weapon_type : WeaponType?
  weapon_unique_skills : Array[SkillId]
  weapon_scaling : WeaponScaling?
}

// アイテムプレフィックス

///|
#derive(Eq, Show)
pub struct ItemPrefix {
  name : String
  modifiers : Array[ModifierType]
}

// アイテムサフィックス

///|
#derive(Eq, Show)
pub struct ItemSuffix {
  name : String
  modifiers : Array[ModifierType]
}

// アイテム

///|
#derive(Eq, Show)
pub struct Item {
  id : ItemId
  base_item : BaseItem
  rarity : ItemRarity
  prefix : ItemPrefix?
  suffix : ItemSuffix?
  level : Level
}

// キャラクターステータス

///|
#derive(Eq, Show)
pub struct CharacterStats {
  max_health : Health
  base_damage : Damage
  critical_chance : Double
  critical_damage : Double
  life_steal : Double
  mp_regen : Mana
  element_modifier : ElementModifier
}

// バフタイプ

///|
#derive(Eq, Show)
pub enum BuffType {
  IncreaseStats(BaseStats)
  IncreaseHealth(Health)
  IncreaseMana(Mana)
  IncreaseDamage(Double)
  IncreaseDefense(Double)
  IncreaseCritical(Double)
  IncreaseLifeSteal(Double)
  ElementResistance(ElementType, Double)
}

// バフ

///|
#derive(Eq, Show)
pub struct Buff {
  id : String
  name : String
  buff_type : BuffType
  duration : Int32
  remaining_turns : Int32
}

// スキルターゲット

///|
#derive(Eq, Show)
pub enum SkillTarget {
  Self
  Enemy
  AllEnemies
}

// スキルタイプ

///|
#derive(Eq, Show)
pub enum SkillType {
  Active
  Passive
  Aura
}

// スキル効果

///|
#derive(Eq, Show)
pub struct SkillEffect {
  effect_type : SkillEffectType
}

// スキル効果タイプ

///|
#derive(Eq, Show)
pub enum SkillEffectType {
  Damage(Damage, Double, ElementType)
  Heal(Health, Double)
  Buff(BuffType, Int32)
  Debuff(BuffType, Int32)
  Summon(MonsterId, Int32)
}

// スキルトリガー条件

///|
#derive(Eq, Show)
pub enum SkillTriggerCondition {
  Always
  OnCritical
  OnKill
  OnLowHealth(Double)
  OnHighHealth(Double)
  EveryNTurns(Int32)
  OnBattleStart
  OnBattleEnd
}

// スキル

///|
#derive(Eq, Show)
pub struct Skill {
  id : SkillId
  name : String
  description : String
  skill_type : SkillType
  mana_cost : Mana
  cooldown : Int32
  target_type : SkillTarget
  effects : Array[SkillEffect]
  trigger_conditions : Array[SkillTriggerCondition]
  required_level : Level
  weapon_type : WeaponType?
}

// プレイヤー

///|
#derive(Eq, Show)
pub struct Player {
  id : PlayerId
  name : String
  class : PlayerClass
  level : Level
  current_health : Health
  current_mana : Mana
  experience : Experience
  base_stats : CharacterStats
  base_attributes : BaseStats
  equipment : Map[EquipmentSlot, Item]
  inventory : Array[Item]
  skills : Array[Skill]
  skill_cooldowns : Map[SkillId, Int32]
  skill_timers : Map[SkillId, Int32]
  active_buffs : Array[Buff]
  element_resistance : ElementResistance
  gold : Gold
}

// モンスターティア

///|
#derive(Eq, Show)
pub enum MonsterTier {
  Common
  Elite
  Rare
  Boss
  Legendary
}

// レアリティウェイト

///|
#derive(Eq, Show)
pub struct RarityWeights {
  common : Double
  magic : Double
  rare : Double
  legendary : Double
}

// ルートエントリー

///|
#derive(Eq, Show)
pub struct LootEntry {
  base_item_id : ItemId
  drop_chance : Double
  rarity_weights : RarityWeights
}

// モンスター

///|
#derive(Eq, Show)
pub struct Monster {
  id : MonsterId
  name : String
  tier : MonsterTier
  level : Level
  current_health : Health
  stats : CharacterStats
  element_resistance : ElementResistance
  loot_table : Array[LootEntry]
}

// セッション状態

///|
#derive(Eq, Show)
pub enum SessionState {
  InProgress
  Paused
  Completed
}

// セッション

///|
#derive(Eq, Show)
pub struct Session {
  id : SessionId
  player : Player
  current_monster : Monster?
  defeated_count : Int32
  wave : Int32
  state : SessionState
  started_at : String
}

// バトルイベント

///|
#derive(Eq, Show)
pub enum BattleEvent {
  PlayerAttack(Damage, Bool)
  MonsterAttack(Damage)
  PlayerHeal(Health)
  MonsterDefeated(Experience)
  ItemDropped(Item)
  PlayerLevelUp(Level)
  PlayerDefeated
  SkillUsed(String)
  SkillDamage(String, Damage, MonsterId, String)
  SkillHeal(String, Health)
  ManaRegenerated(Mana)
  NotEnoughMana
}
