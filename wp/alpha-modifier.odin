#+build linux
package wp
@(private)
alpha_modifier_v1_types := []^interface {
	nil,
	&alpha_modifier_surface_v1_interface,
	&wl.surface_interface,
}
/* 
      This interface allows a client to set a factor for the alpha values on a
      surface, which can be used to offload such operations to the compositor,
      which can in turn for example offload them to KMS.

      Warning! The protocol described in this file is currently in the testing
      phase. Backward compatible changes may be added together with the
      corresponding interface version bump. Backward incompatible changes can
      only be done by creating a new major version of the extension.
     */
alpha_modifier_v1 :: struct {}
alpha_modifier_v1_set_user_data :: proc "contextless" (alpha_modifier_v1_: ^alpha_modifier_v1, user_data: rawptr) {
   proxy_set_user_data(cast(^proxy)alpha_modifier_v1_, user_data)
}

alpha_modifier_v1_get_user_data :: proc "contextless" (alpha_modifier_v1_: ^alpha_modifier_v1) -> rawptr {
   return proxy_get_user_data(cast(^proxy)alpha_modifier_v1_)
}

/* 
        Destroy the alpha modifier manager. This doesn't destroy objects
        created with the manager.
       */
ALPHA_MODIFIER_V1_DESTROY :: 0
alpha_modifier_v1_destroy :: proc "contextless" (alpha_modifier_v1_: ^alpha_modifier_v1) {
	proxy_marshal_flags(cast(^proxy)alpha_modifier_v1_, ALPHA_MODIFIER_V1_DESTROY, nil, proxy_get_version(cast(^proxy)alpha_modifier_v1_), 1)
}

/* 
        Create a new alpha modifier surface object associated with the
        given wl_surface. If there is already such an object associated with
        the wl_surface, the already_constructed error will be raised.
       */
ALPHA_MODIFIER_V1_GET_SURFACE :: 1
alpha_modifier_v1_get_surface :: proc "contextless" (alpha_modifier_v1_: ^alpha_modifier_v1, surface_: ^wl.surface) -> ^alpha_modifier_surface_v1 {
	ret := proxy_marshal_flags(cast(^proxy)alpha_modifier_v1_, ALPHA_MODIFIER_V1_GET_SURFACE, &alpha_modifier_surface_v1_interface, proxy_get_version(cast(^proxy)alpha_modifier_v1_), 0, nil, surface_)
	return cast(^alpha_modifier_surface_v1)ret
}

/*  */
alpha_modifier_v1_error :: enum i32 {
	already_constructed = 0,
}
@(private)
alpha_modifier_v1_requests := []message {
	{"destroy", "", raw_data(alpha_modifier_v1_types)[0:]},
	{"get_surface", "no", raw_data(alpha_modifier_v1_types)[1:]},
}

alpha_modifier_v1_interface : interface

/* 
      This interface allows the client to set a factor for the alpha values on
      a surface, which can be used to offload such operations to the compositor.
      The default factor is UINT32_MAX.

      This object has to be destroyed before the associated wl_surface. Once the
      wl_surface is destroyed, all request on this object will raise the
      no_surface error.
     */
alpha_modifier_surface_v1 :: struct {}
alpha_modifier_surface_v1_set_user_data :: proc "contextless" (alpha_modifier_surface_v1_: ^alpha_modifier_surface_v1, user_data: rawptr) {
   proxy_set_user_data(cast(^proxy)alpha_modifier_surface_v1_, user_data)
}

alpha_modifier_surface_v1_get_user_data :: proc "contextless" (alpha_modifier_surface_v1_: ^alpha_modifier_surface_v1) -> rawptr {
   return proxy_get_user_data(cast(^proxy)alpha_modifier_surface_v1_)
}

/* 
        This destroys the object, and is equivalent to set_multiplier with
        a value of UINT32_MAX, with the same double-buffered semantics as
        set_multiplier.
       */
ALPHA_MODIFIER_SURFACE_V1_DESTROY :: 0
alpha_modifier_surface_v1_destroy :: proc "contextless" (alpha_modifier_surface_v1_: ^alpha_modifier_surface_v1) {
	proxy_marshal_flags(cast(^proxy)alpha_modifier_surface_v1_, ALPHA_MODIFIER_SURFACE_V1_DESTROY, nil, proxy_get_version(cast(^proxy)alpha_modifier_surface_v1_), 1)
}

/* 
        Sets the alpha multiplier for the surface. The alpha multiplier is
        double-buffered state, see wl_surface.commit for details.

        This factor is applied in the compositor's blending space, as an
        additional step after the processing of per-pixel alpha values for the
        wl_surface. The exact meaning of the factor is thus undefined, unless
        the blending space is specified in a different extension.

        This multiplier is applied even if the buffer attached to the
        wl_surface doesn't have an alpha channel; in that case an alpha value
        of one is used instead.

        Zero means completely transparent, UINT32_MAX means completely opaque.
       */
ALPHA_MODIFIER_SURFACE_V1_SET_MULTIPLIER :: 1
alpha_modifier_surface_v1_set_multiplier :: proc "contextless" (alpha_modifier_surface_v1_: ^alpha_modifier_surface_v1, factor_: u32) {
	proxy_marshal_flags(cast(^proxy)alpha_modifier_surface_v1_, ALPHA_MODIFIER_SURFACE_V1_SET_MULTIPLIER, nil, proxy_get_version(cast(^proxy)alpha_modifier_surface_v1_), 0, factor_)
}

/*  */
alpha_modifier_surface_v1_error :: enum i32 {
	no_surface = 0,
}
@(private)
alpha_modifier_surface_v1_requests := []message {
	{"destroy", "", raw_data(alpha_modifier_v1_types)[0:]},
	{"set_multiplier", "u", raw_data(alpha_modifier_v1_types)[0:]},
}

alpha_modifier_surface_v1_interface : interface

@(private)
@(init)
init_interfaces_alpha_modifier_v1 :: proc "contextless" () {
	alpha_modifier_v1_interface.name = "wp_alpha_modifier_v1"
	alpha_modifier_v1_interface.version = 1
	alpha_modifier_v1_interface.method_count = 2
	alpha_modifier_v1_interface.event_count = 0
	alpha_modifier_v1_interface.methods = raw_data(alpha_modifier_v1_requests)
	alpha_modifier_surface_v1_interface.name = "wp_alpha_modifier_surface_v1"
	alpha_modifier_surface_v1_interface.version = 1
	alpha_modifier_surface_v1_interface.method_count = 2
	alpha_modifier_surface_v1_interface.event_count = 0
	alpha_modifier_surface_v1_interface.methods = raw_data(alpha_modifier_surface_v1_requests)
}

// Functions from libwayland-client
import wl ".."
