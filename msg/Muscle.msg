# A muscle of the body.
#
# The constants are the muscles usually recorded with EMG. Another muscle uses its anatomical name, in the
# same style.

uint8 SIDE_UNKNOWN = 0
uint8 SIDE_LEFT = 1
uint8 SIDE_RIGHT = 2

# shoulder and neck
string STERNOCLEIDOMASTOID = "sternocleidomastoid"
string UPPER_TRAPEZIUS = "upper_trapezius"
string MIDDLE_TRAPEZIUS = "middle_trapezius"
string LOWER_TRAPEZIUS = "lower_trapezius"
string SERRATUS_ANTERIOR = "serratus_anterior"
string ANTERIOR_DELTOID = "anterior_deltoid"
string MIDDLE_DELTOID = "middle_deltoid"
string POSTERIOR_DELTOID = "posterior_deltoid"
string INFRASPINATUS = "infraspinatus"
string PECTORALIS_MAJOR = "pectoralis_major"
string LATISSIMUS_DORSI = "latissimus_dorsi"

# arm
string BICEPS_BRACHII = "biceps_brachii"
string BRACHIALIS = "brachialis"
string TRICEPS_BRACHII_LONG_HEAD = "triceps_brachii_long_head"
string TRICEPS_BRACHII_LATERAL_HEAD = "triceps_brachii_lateral_head"

# forearm and hand
string BRACHIORADIALIS = "brachioradialis"
string FLEXOR_CARPI_RADIALIS = "flexor_carpi_radialis"
string FLEXOR_CARPI_ULNARIS = "flexor_carpi_ulnaris"
string FLEXOR_DIGITORUM_SUPERFICIALIS = "flexor_digitorum_superficialis"
string EXTENSOR_CARPI_RADIALIS = "extensor_carpi_radialis"
string EXTENSOR_CARPI_ULNARIS = "extensor_carpi_ulnaris"
string EXTENSOR_DIGITORUM = "extensor_digitorum"
string ABDUCTOR_POLLICIS_BREVIS = "abductor_pollicis_brevis"

# trunk
string RECTUS_ABDOMINIS = "rectus_abdominis"
string EXTERNAL_OBLIQUE = "external_oblique"
string ERECTOR_SPINAE_LONGISSIMUS = "erector_spinae_longissimus"
string ERECTOR_SPINAE_ILIOCOSTALIS = "erector_spinae_iliocostalis"
string MULTIFIDUS = "multifidus"

# hip and thigh
string GLUTEUS_MAXIMUS = "gluteus_maximus"
string GLUTEUS_MEDIUS = "gluteus_medius"
string TENSOR_FASCIAE_LATAE = "tensor_fasciae_latae"
string ILIOPSOAS = "iliopsoas"
string SARTORIUS = "sartorius"
string ADDUCTOR_LONGUS = "adductor_longus"
string GRACILIS = "gracilis"
string RECTUS_FEMORIS = "rectus_femoris"
string VASTUS_LATERALIS = "vastus_lateralis"
string VASTUS_MEDIALIS = "vastus_medialis"
string BICEPS_FEMORIS = "biceps_femoris"
string SEMITENDINOSUS = "semitendinosus"
string SEMIMEMBRANOSUS = "semimembranosus"

# lower leg
string TIBIALIS_ANTERIOR = "tibialis_anterior"
string PERONEUS_LONGUS = "peroneus_longus"
string PERONEUS_BREVIS = "peroneus_brevis"
string GASTROCNEMIUS_MEDIALIS = "gastrocnemius_medialis"
string GASTROCNEMIUS_LATERALIS = "gastrocnemius_lateralis"
string SOLEUS = "soleus"

uint8 side     # SIDE_*
string name    # one of the constants or another name
