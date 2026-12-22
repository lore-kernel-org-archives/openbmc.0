Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85937606A31A
	for <openbmc@archiver.kernel.org>; Tue, 22 Dec 2026 13:37:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=stwcx.xyz header.i=@stwcx.xyz header.a=rsa-sha256 header.s=fm3 header.b=ph16t7L9;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=pxOpaVPw
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jtx4j0XTtz2yb9;
	Wed, 23 Dec 2026 00:37:09 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=103.168.172.150
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797946628;
	cv=none; b=WYNTPd5iPfvidA1K6vNk21mb7wmZmW1YD/zMjNo5VjqKMJp7OmALic8X1GPh056/jmQK/BeslUhTi+CEuEY7p8GEvz5mzS9v/RIVxClbwEx32OPzRRrVhJQo3RZ54HS0lDoJEY0ltlka0mArU5YDskbEDFYREqldgxmilFTmBIEaWhwFq/mxmHF5no1/Cw4zs2alD4GCkITiArCYX+TOYzHGrrfSR+hV1zTJTkXZGcO6rffOnPwRqnjiRSdGxTZ2Pixr5gL8iso0TOaO6zs9wLowoTVsMgLANt+d02L+ZSf1EdYQwYAa+WhjNlLLncgndUy0VqZdZQkSYTZp1GyWGg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797946628; c=relaxed/relaxed;
	bh=+2A2nQKxi4lA83t5TSLuXNFnOxumHonCmQEqNZbmRCk=;
	h=Date:From:To:Subject:Message-ID:MIME-Version:Content-Type:
	 Content-Disposition; b=jjjW51zU1KIbYo/BVsEpGnHbzPgSyfnTgHj/C1zgrrndCHsfjqPWM6Gp8AEpp/cKtqCaikjA8mFNiYoZyEG+jLG51jhGT1JTrxeC5K17ejiW7R4KXHy0NKGpD0B6X0q3sEs+1Rjn6mqYzwiaHSTMMtapqZSHdPUltNdOPtsn3avyv5dO47mRIUK9LRdQYnTZk7Lmt+v4NjKLFbKO4hlEgA4qomu+1fAfUFNtWCYgwPb1MnBabYO150fN75PzUknSBi4QCOKN+N9s603N4dAg6mFBr1p09pjB2EtU5Goq+Js1jMfaZp2g8UikUtdbgK1YxrrbgI60w2OE2ve/8W7Hjw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=none (p=none dis=none) header.from=stwcx.xyz; dkim=pass (2048-bit key; unprotected) header.d=stwcx.xyz header.i=@stwcx.xyz header.a=rsa-sha256 header.s=fm3 header.b=ph16t7L9; dkim=pass (2048-bit key; unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=pxOpaVPw; dkim-atps=neutral; spf=pass (client-ip=103.168.172.150; helo=fout-a7-smtp.messagingengine.com; envelope-from=patrick@stwcx.xyz; receiver=lists.ozlabs.org) smtp.mailfrom=stwcx.xyz
Authentication-Results: lists.ozlabs.org; dmarc=none (p=none dis=none) header.from=stwcx.xyz
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=stwcx.xyz header.i=@stwcx.xyz header.a=rsa-sha256 header.s=fm3 header.b=ph16t7L9;
	dkim=pass (2048-bit key; unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=pxOpaVPw;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=stwcx.xyz (client-ip=103.168.172.150; helo=fout-a7-smtp.messagingengine.com; envelope-from=patrick@stwcx.xyz; receiver=lists.ozlabs.org)
X-Greylist: delayed 483 seconds by postgrey-1.37 at boromir; Wed, 23 Dec 2026 00:37:06 AEDT
Received: from fout-a7-smtp.messagingengine.com (fout-a7-smtp.messagingengine.com [103.168.172.150])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jtx4f29zWz2xr2
	for <openbmc@lists.ozlabs.org>; Wed, 23 Dec 2026 00:37:06 +1100 (AEDT)
Received: from phl-compute-05.internal (phl-compute-05.internal [10.202.2.45])
	by mailfout.phl.internal (Postfix) with ESMTP id DE9AEEC01F3
	for <openbmc@lists.ozlabs.org>; Tue, 22 Dec 2026 08:28:59 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-05.internal (MEProxy); Tue, 22 Dec 2026 08:28:59 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=stwcx.xyz; h=cc
	:content-type:content-type:date:date:from:from:in-reply-to
	:message-id:mime-version:reply-to:subject:subject:to:to; s=fm3;
	 t=1797946139; x=1798032539; bh=+2A2nQKxi4lA83t5TSLuXNFnOxumHonC
	mQEqNZbmRCk=; b=ph16t7L91yDmQRdUDk3jgt9D4sm8fJ34M+edgRXmXVO8hjAL
	jbneQgxn0gQNbHO0xv50lTwcknzAgQK8qBLSdYUILIwri9VkqiXMx4BpK+XRPmHY
	ddF2e7LHPHvZ4CAL+X6Cj+qIa1bWVC/ikRDGHzcfmnjQ+eTi8RyFr7yRcGtxpWRt
	QDvnAPsm2mn7N/EbYDL2c7X/sul7mVzbWAEHqW5SZDIvAHBhXxs7BhOZ90WNMkEC
	bRNvyjnMgElfeX4geRqln2TNZusVo1OKVnJHPC5CtTLWfeHFO9XMwBOHlASSDs74
	kUXzNVlWXL4gPAiVjAcduFESYdRKAWLwvgpRdg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:message-id
	:mime-version:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797946139; x=
	1798032539; bh=+2A2nQKxi4lA83t5TSLuXNFnOxumHonCmQEqNZbmRCk=; b=p
	xOpaVPwctjOJu+MqY/3bYExO0hdBP9kwbvrF7FH+S146qiK8BqLfjNwIaW9C0njC
	HjIdgU9p0xYZE7DIx5kfHC5ug3iPbgNK8z6VSp1D5CUhkERx5ZhI9dXbMTBpgtb6
	k/EVfGeKwfCOxDugw/ikQlPTuWbmhEIHHNwlmcMYK62cucbbHtp/pEPbx+Jhz6tT
	KMLu2wYhr3NmZ5zaKGKP3XUwTWu2e56+R/n9Ti1SOMkcDeVWrP6GArgGXp0ZxhtK
	X6wlD1M7tuLgouUfXv/dxw2vVnLCcfDKLonxai58f8u1QiMf3DjzgTM0iKbwnKsM
	wCjDshHPnnCBRBPoTbyZQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=stwcx.xyz a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797946139; d=stwcx.xyz;
	mf=PHBhdHJpY2tAc3R3Y3gueHl6Pg==;
	rt=PG9wZW5ibWNAbGlzdHMub3psYWJzLm9yZz4=;
	s=fm3:rsa-sha256:qHlWxCPO+RbLuDaHv6U/MZyUvOfi8sFjooadIuPQ9k2Sw5l
	BFGLFa4MptEmTzGgIvr2zLX37V+lZ/2n6JX2k4zFQ7ydmld6oesjiiYGxwAZssMZ
	UWUy9+l5+eoBGvEUAat+YXZsGZ+Vrnvap8ATXCG+3yUEbs9RwP4+DAh5XDYZqTNp
	MYBNL0L5wie7+aZicjMqhmKS7+R+rAV356sz8PYfX0I38+dyPmwD+wY5OlBM8sRZ
	wr50wOkWWgTW2I9qVkrJFjCJdOzdcSCISxx0H49iE0b+bhobGlkl4Kfo8JUihhJQ
	nqrmaf7EYfu7Wfb1elJ0Pz2BP9MNWK0UIcLEYrw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=9;
	hn=content-disposition,content-type,date,feedback-id,from,
	message-id,mime-version,subject,to;
Message-Instance: m=1; h=sha256:IrMK7xmLj7wu8ltWTm3y+cdwmPnOKrle85eUqzRtrT4=:QofAuaxwjzI8DJCGQKtQLwkoTCpDDkI+cRpuPR86bJk=;
X-ME-Sender: <xms:G3sqa_LeDNdsJBjD1xgyfxX4r8kDnumyxoswNzidTMIQi4f-EBXgrA>
    <xme:G3sqa6FtgCrFlr2xBFVRnCDXNyJG86cvW_q2Eqx8nAPusfP7P2guvcNGdT4gs3Pko
    CPSK4Bfzy_podoxx5SO5e3tKBaLD8dTrEPfLxbWmAbpJ4lS1FjngZM>
X-ME-Received: <xmr:G3sqa9W-u6X_oGf-haauzb576CXkLmbHoalsXiBbUcQIfyxQqmXyKfXlIS8>
X-ME-Proxy-Cause: dmFkZTGMC8MyEuGwwg4v/5PiKZmq69wwY0ci4ii3JtvKZXuL+ZjVXSMMWQv7Qc1zml46n4
    MfNZlxUcTaVHvkzYXFgfo/ocvc7LyEUcl4wuX9/YRnvADbkfZ+JlN0srzGGtY30tbS/7JL
    IooWfcpfpHXep5YCnPrChlvOYnyOASL/duicWTDus6VhB8JeV9LySPh85q+kDqhUcu0DeK
    4dRTjlqfNZ4qJI0eoxe8N5Xn1hBfE2oInb9AbVdJaLDDyTHtsJa9NOtNruOsp6xOKsga4+
    FS34Y2QkmqBSJexrQpJBkT5nv9b3JLxRgjRYevvN/ytoVHKXGyqZfGxpRR3hvWKlF2nkEu
    ciiMnaD0nBLoARJwYUGUx/XEZ5rjRFGD2IhH1HrefnDrGcmmo/KdEE11bfzhR2NFUbmRsq
    btYnfXA0uViQM628EyHNJRZ355YsxmRkW5g8O6uthb0jQNydD4aB9N8DxjP5sZt64JAUOw
    bqElDSU4XXc9q0qzkXJPFBpb48NsaNem5m0BentX5Y6QUmtn7ceDByWn0RLC+IauFZlPV5
    eWebZZDIdkgUGCKb989XOe9hr4q9MpVdXREuTVPpw02EoJxuFBku9V4kTsX7vAo/2kW8CA
    3am0Fn5clyE5PiGDWXOXjX7KYohKO9vlLfUgPS53OqIXvqISmDAkNYbg9ncA
X-ME-Proxy: <xmx:G3sqa9gfNUn6-MY0-ny3s5K_madPRJgjMRbIQQ35mehUHS97zwQ8hQ>
    <xmx:G3sqa2SUfzKeg4xGgL-dXs0XMT_OqPC1ZMrUUwJGopEWNmVUX2FqEA>
    <xmx:G3sqa4HzfmVrXzhDRl_lZX5sl32TpdCwP20x4uiO39rgYkBDFFKFig>
    <xmx:G3sqa2mdvq0d8cBoRI9fMayosE5m5-BtwnrAFtPkyZrRmt7GUUx4Nw>
    <xmx:G3sqa-5kxGv3JwBauNbMk19LDmaj6xRABJxirwdEtp7v8LcxJJ76GjVy>
Feedback-ID: i68a1478a:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA for
 <openbmc@lists.ozlabs.org>; Tue, 22 Dec 2026 08:28:59 -0500 (EST)
Date: Tue, 22 Dec 2026 08:28:58 -0500
From: Patrick Williams <patrick@stwcx.xyz>
To: OpenBMC List <openbmc@lists.ozlabs.org>
Subject: Yocto update: layer renames, meta-common restructure and
 dynamic-recipes migration for downstream layers
Message-ID: <ayp7GIlSpOQuoir0@heinlein>
X-Mailing-List: openbmc@lists.ozlabs.org
List-Id: <openbmc.lists.ozlabs.org>
List-Help: <mailto:openbmc+help@lists.ozlabs.org>
List-Owner: <mailto:openbmc+owner@lists.ozlabs.org>
List-Post: <mailto:openbmc@lists.ozlabs.org>
List-Subscribe: <mailto:openbmc+subscribe@lists.ozlabs.org>,
  <mailto:openbmc+subscribe-digest@lists.ozlabs.org>,
  <mailto:openbmc+subscribe-nomail@lists.ozlabs.org>
Precedence: list
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha256;
	protocol="application/pgp-signature"; boundary="c//VC/OZJb6bosTv"
Content-Disposition: inline
X-Spam-Status: No, score=-5.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FROM_SUSPICIOUS_NTLD,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,T_PDS_OTHER_BAD_TLD autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--c//VC/OZJb6bosTv
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

Greetings,

As part of the upcoming Yocto update (garburn), I'm making a number
of changes to the OpenBMC layer layout that will affect downstream
layers. The changes for meta-phosphor, meta-aspeed, and meta-nuvoton
have merged and I am working through CI on the company machine layers.

1. Layer renames (breaking)

Following upstream Yocto 6.2, LAYERNAMEs now match directory names:

  phosphor-layer        -> meta-phosphor          (likewise aspeed,
  google, openpower, qualcomm, ...)
  facebook-layer        -> meta-facebook-common
  catalina-layer        -> meta-facebook-catalina
                          (all facebook machine layers likewise)
  ibm-layer             -> meta-ibm-common
  nuvoton-layer         -> meta-nuvoton-common
  intel                 -> meta-intel-openbmc-common
  common-layer (amd/hpe)-> meta-amd-common / meta-hpe-common

Machine layers are vendor-qualified: meta-<vendor>-<machine>, and
meta-common sublayers are meta-<vendor>-common. Layers that do not
set LAYERNAME are now a fatal error, and old names no longer resolve.

Please update, in your layers:
- LAYERDEPENDS entries naming OpenBMC layers
- BBFILES_DYNAMIC triggers and dynamic-recipes/ directory names
- any layer-<name> overrides, have_layer() calls, or LAYERDIR_<name>
  references

Note the upstream renames in the same release also apply:
core -> oe-core, openembedded-layer -> meta-oe,
networking-layer -> meta-oe-networking, meta-python -> meta-oe-python,
tpm-layer -> meta-tpm.

2. Nested layers are no longer permitted

New BitBake refuses a layer listed inside another listed layer.
Vendor layers that were both a layer and a container for machine
sublayers have been restructured: shared content now lives in a
meta-<vendor>/meta-common sublayer, and variant layers that were
nested inside platform layers are flat siblings (e.g.
meta-facebook/meta-catalina/meta-clemente is now
meta-facebook/meta-clemente).

Consequences for downstream:
- Update BBLAYERS to list e.g. meta-facebook/meta-common instead of
  meta-facebook, and meta-<vendor>/meta-<machine> paths for variants.
  Existing build directories need their bblayers.conf updated.
- Recipes that reached parent-layer files via relative
  FILESEXTRAPATHS (../../../...) will break; reference the owning
  layer explicitly instead.

3. dynamic-layers -> dynamic-recipes

BBFILES_DYNAMIC is ignored by the new BitBake. Dynamic recipes must
live in dynamic-recipes/<trigger-layer-name>/, using the *new* names
above (e.g. dynamic-recipes/meta-aspeed, .../meta-nuvoton-common,
=2E../meta-tpm). The phosphor tpm append keeps a transitional symlink
at the old location.

4. layer.conf format

- LAYERNAME is mandatory; LAYERSERIES_COMPAT should list
  "garburn blacksail" (wrynose dropped).
- BBFILE_COLLECTIONS/BBFILE_PATTERN/BBFILE_PRIORITY, BBPATH and
  BBFILES in layer.conf are now ignored (warnings); BitBake derives
  them. BBFILE_PRIORITY is gone: provider selection is now by
  LAYERDEPENDS ordering plus DEFAULT_PREFERENCE/PREFERRED_VERSION,
  so add explicit LAYERDEPENDS on layers you intend to override.
- Only LAYER_PASSTHROUGH_VARS_PREFIXES variables are honoured from
  layer.conf; move layer-scoped variables to conf/layervars.conf and
  global ones to distro/fragment configuration.

Transition note: until the subtree updates land, the vendor commits
keep the suffixed variables and BBFILE_* lines, so they remain
buildable with the current BitBake; the rename commit on top of the
subtree updates switches collections to the new names atomically.

Feel free to reach out if you encounter any issues with this
migration.

--=20
Patrick Williams

--c//VC/OZJb6bosTv
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iQJPBAABCAA5FiEEBGD9ii4LE9cNbqJBqwNHzC0AwRkFAmsqexgbFIAAAAAABAAO
bWFudTIsMi41KzEuMTIsMiwyAAoJEKsDR8wtAMEZJYcP/jAOeTUsiJwY+gyevsYn
LpnOhyuyPY3FDhefTckw39KULf74khJ1klSjHK+BUSWFaE+aJwhjdyqUPswBMEsy
pn7XAS7CGnJQ6HvWJqNBhVEqvkdh7Vxgp/VUSuSq3C+T8SAs3RJdnY4OL55Kr/E+
ObcXjNLvr8/TjLkBRie09TEF+LPBFgfGLyZfLTnRPqrByZBmHUzvKvfTwGmqU6Wu
+8VuD4i2joEMtxrrltfwmvvTSeYrrweISi+BhTg13TQgc1UvYXicnWOoZjQwDekR
QxfAAhqWZyvhH+pqFQ63RWEUIyJhaJXfkW5y0Y0vV7QccHFi0xUeYBkig+/4+bHf
AKEAXaw4k9GRPkgnTzy23HaWLBJRrP+z0mdafca/dq9sHmDGP+Ym2pFAvGwTWd/d
HzGTbA0LhQZchLd9w/CKfWngyIe0KlIvuvkvlWnEQfqz9TWha9hNDXrrNbIdYYvz
PV9dv0E8XDb05iaKVEFjxhmUYJmZQ63kObCsXkYF6+Bu3Xn/4/snSEdyTaVGKJYQ
/R7yhwiDNoQJg+085kuKVX6z3Rdw8NRNMmUoibI16g6YlA6cyKm4G9ki5KKN6kQi
6kJDMqcyFkYx/hfwWL0b5JcL+DBjS1k7Xmrs8XTPt50inFDU7yi4pwFNoraHFA7I
Rjw6Y2IiQJAMw07kA/mrPqUv
=kXJl
-----END PGP SIGNATURE-----

--c//VC/OZJb6bosTv--

