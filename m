Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A873C606A32D
	for <openbmc@archiver.kernel.org>; Thu, 17 Dec 2026 16:30:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=stwcx.xyz header.i=@stwcx.xyz header.a=rsa-sha256 header.s=fm3 header.b=YT2LFGfw;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=nn8T3jbm
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jqx8W1yHqz3bmc;
	Fri, 18 Dec 2026 03:30:03 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=202.12.124.152
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797525002;
	cv=none; b=AC44Gdq7GkdbX256eMsV8cZmG/rZEyN4POvY1Wijn6WAjSGR6u89iZS/VI5JBAhCcIJiQQDtKV3QoUK9inbXtqEp87h/coacL/v1Fm9mQMRz21/Jwg80bjtAsV8T8sIMFB0RKJGfZWMayXqKqhfP8KNOXkJQF5bDSUBzRjpsovFyAQypXuui3x7UkaKIa9GEeFnzPaD8sBSzf474AuC5rAuzOY8+8PCnxsmtvPUC+hICEqMFI+jZz81i/1V1E1KpTuJIxRV0jEdgPgTMxvgv+XSc/6x9ygH4EFw1WQ/RsLE99uH5LGOohgM6TazK3kgbqTOp0EE9bvrFJsb8w8xjvw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797525002; c=relaxed/relaxed;
	bh=Eepm+JTzR0dmXIIAI0ck8LBQyVgqye1TikGHVsAnt08=;
	h=Date:From:To:Subject:Message-ID:MIME-Version:Content-Type:
	 Content-Disposition; b=HdMNTD4J/h12fuJZqx52vz6ULwE+hPwZCdcZRuiy3ZOw9sQtJr9p+UVtaPkkIBVspDiLWJJeYAHgmTrAIQwxpFX3e8VmsI+kBpE5pPTs40umP/nbky7sZ3MHRsTuydITzE6c/koTUmwuJ+nKX2xFhcHNgdfdjXaFySwPqV7TAYhcycHUzYOa9d3XRqTtB+62oLFuc2+NhbKsOi+NCUpSNdoE5YSDBOUiZ1ix6uYwvGrnp3Sk8sE3PkXdi6wy7Bb/ApjBiqwxGIhufwrKietP39NlxqD8e6BIcY/qYCfg+zcabCYCGVy8dr5rv6PSqV+/5/vCShpsiF2AFhIGx6oOpg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=none (p=none dis=none) header.from=stwcx.xyz; dkim=pass (2048-bit key; unprotected) header.d=stwcx.xyz header.i=@stwcx.xyz header.a=rsa-sha256 header.s=fm3 header.b=YT2LFGfw; dkim=pass (2048-bit key; unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=nn8T3jbm; dkim-atps=neutral; spf=pass (client-ip=202.12.124.152; helo=fhigh-b1-smtp.messagingengine.com; envelope-from=patrick@stwcx.xyz; receiver=lists.ozlabs.org) smtp.mailfrom=stwcx.xyz
Authentication-Results: lists.ozlabs.org; dmarc=none (p=none dis=none) header.from=stwcx.xyz
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=stwcx.xyz header.i=@stwcx.xyz header.a=rsa-sha256 header.s=fm3 header.b=YT2LFGfw;
	dkim=pass (2048-bit key; unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=nn8T3jbm;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=stwcx.xyz (client-ip=202.12.124.152; helo=fhigh-b1-smtp.messagingengine.com; envelope-from=patrick@stwcx.xyz; receiver=lists.ozlabs.org)
Received: from fhigh-b1-smtp.messagingengine.com (fhigh-b1-smtp.messagingengine.com [202.12.124.152])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jqx8S171Qz3bmH
	for <openbmc@lists.ozlabs.org>; Fri, 18 Dec 2026 03:29:59 +1100 (AEDT)
Received: from phl-compute-03.internal (phl-compute-03.internal [10.202.2.43])
	by mailfhigh.stl.internal (Postfix) with ESMTP id 3CC9A7A015B
	for <openbmc@lists.ozlabs.org>; Thu, 17 Dec 2026 11:29:55 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-03.internal (MEProxy); Thu, 17 Dec 2026 11:29:55 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=stwcx.xyz; h=cc
	:content-type:content-type:date:date:from:from:in-reply-to
	:message-id:mime-version:reply-to:subject:subject:to:to; s=fm3;
	 t=1797524995; x=1797611395; bh=Eepm+JTzR0dmXIIAI0ck8LBQyVgqye1T
	ikGHVsAnt08=; b=YT2LFGfwp8Pp9TGOB3wUIKu/rN/FXdRdk+fxO2w6LRCYdKtJ
	tc2aUDqIROq7InP2AwH03zYlpf5sxYxl24jqlQ+Gw0p5+OcFlnijUpmauI6/sivt
	ihiNfKe7NERGhF3AyOURpm7I04EXmpxvF43gccHGvTVzBwdy9wm+SSOlTQ9RPFcR
	AyQqL8EdRpGgOXaRxDH/dFgaYXaIR/udL96pTvIRlfQRoBuLeqtbw00E4QCjDzYr
	Pmnv9mGhtFmHZhuDW6sx8w7zgIC7v0QMT9zq44FjTrzw0hjA773TuCZF0wg5lMuV
	c+3l6dS7DNNM6WvKP3H6vztDYTO/Ai7YqbDe5A==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:message-id
	:mime-version:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797524995; x=
	1797611395; bh=Eepm+JTzR0dmXIIAI0ck8LBQyVgqye1TikGHVsAnt08=; b=n
	n8T3jbm1KaAHuJsbt19+bGJN+fLXhmjVnVK4VXs5sbqfe67f2r61R3EofLl4NInX
	jluVInCllDNhLapVy7TrXEXxI9f8V58rNZm76SswMYaDWovu94HJDyTBnGTn1vyR
	MeUpsMWI94ec6bxxOrQg675OVPYCJzDPJ+O/tTmi1rv3iYTIK9A9yc3Y86er5zTL
	dXL1gbMZaV682fX5eP5vTJz7yB05+PCcAUMt54OxdLb8Nn7kzrdtVK8vwP+T1/v0
	9XJIngCGKuiSNqMoqwoaOHd5kZ7kAjZd1odnuqN//yJIvo7U+h1LeuHr+FtDij8l
	5sj/SFWgC6crKrcDwyC/Q==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=stwcx.xyz a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797524995; d=stwcx.xyz;
	mf=PHBhdHJpY2tAc3R3Y3gueHl6Pg==;
	rt=PG9wZW5ibWNAbGlzdHMub3psYWJzLm9yZz4=;
	s=fm3:rsa-sha256:pCsa1GU8DEdeWq/H4KWCaOWbbWht2sLTLmaEV9phGCw9p+J
	ynakfCq8g3YoBh67q1rrts2BXMaMOTTecXjpqWRClF4YvDZ42+MBW0HXVVNpeOnI
	k3P83sX6tHEWrP18qW62sKDwrJ9waY4f6TLpfGvcpN6RroZhg82ZpLcrUVrul0Ic
	5P+eUvjGtjaJI6X7eaDmtCjUhIgstwnS33DXOv53Ck8NrcG0+7moFSCeAYKE1+wJ
	QcbAGEOlUtDp3LeloalNhTa6A6VIU6uTKWJqb+J+rM+4tEGh5cpuAQeUe1JAKEEK
	JGsOZK4DbZHqATUuJ5W9kkN5AkUDxE6snqkZH3w==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=9;
	hn=content-disposition,content-type,date,feedback-id,from,
	message-id,mime-version,subject,to;
Message-Instance: m=1; h=sha256:NQ023zVSSgLYeHzJJt5SIGkDvlu32AUe0kGXjqXxuLA=:khnl2tCerWjsz/TBIPWyS4q7P4IVljac1l9EtKM676Q=;
X-ME-Sender: <xms:Ag4ka_nnFUt5o_D4DIm6ydM6roRQKDHeWc4FCN4QP3aVbW_AQyl1xg>
    <xme:Ag4ka5yP6RSzobW3LtTwR0-0HZVwkt8ICuV-4dAcf-1G17-YtO-M0xiqoBSxlgbb8
    30zh-wM4kv73PTIy-fUZ1hT-2IdyBqilzHF-3DwjKfywLjvWudG95SV>
X-ME-Received: <xmr:Ag4ka7S4aubqe0yQeOYlYz3eb2nfdqlQ133PyVSaFcGm7b2PHE9-MCTIQA4>
X-ME-Proxy-Cause: dmFkZTEbLr3OZJln4ORdiEHFUKWZfPWv7okIPPCW+4+QmqEpAz7lrslt40Lo7gPgQIPR32
    /efp2oIFzcWyszJVoV4PDav3Z8KH69/2QMpIb1qg3DE6zPio8bqh2IS5GQ6HZo5FGTPBhM
    6//xQZCjzgJecvlaNI8owxiysinuE73fJ2R2nSh0VytTGPSAZbLesUa/UqojHI09mxPDT1
    ++5xh8H/Rm+a5cseRoh6km8GBVMjbPoFFolxOvgYFuD9Ov3AMgD2e7WYusdQGv7i1bmKDc
    yvXa3YOZ8EjvXVPvduV1uMK8gjxJyWGMWZOlpi2aYPKvRafOGT2Fwe++5oa/lwT7b28ToU
    Bs6VW+5gfMhLt7LvgGAcVaXf8pUSpYuYLll0DbD68utZWj/At1n2L0e5HkrlgKuhS089Ok
    BiOSxTloIL24QrdHYt4Pgjee7A2wL3Tpio2rEx0fw5bbc+OHz6U56MA22vN3KDvsi2Anxa
    VFuM2IXYAKjR4gvBrZus7ZYL/m6r5wEVT47DgHlJEj2ypN9MdDEk7W41HWpyG5ILB8A7Kf
    WqLNrnps2fiV0zhA4aMAMwTb5dDYNrsNb/CWksnKpBGQJ6PtscfABPxaNrGQtnqW1fDVpC
    TNSYrlveKPbJ9DTHH1nZmRjsBR6RLAUIWkxcgK21iuNPgqtyaoiWVia6uj4w
X-ME-Proxy: <xmx:Ag4ka8vdx8M3H2SlqVM7EnKmt5m2y0-eWc8n80m9RKviKFgCZrdNTw>
    <xmx:Ag4ka9vGpg9uXwT4cHEsLsuB38UYFwFLGXxH5qnZd66jfbH1W4-Wwg>
    <xmx:Ag4kayxaOn4GzWp93kS8WTiqnbOh9y8bIHd90_32K8pmB50SKuLNdg>
    <xmx:Ag4kazj2aoOLG0dI90Hap0qlFwyeaudgmEUGCsJ_gyc5AyCKoxx70Q>
    <xmx:Aw4ka9H9Jhat_P-ypARlvVCxxIiypg6LiiavxBwF48_ZsS78Li7CpSTc>
Feedback-ID: i68a1478a:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA for
 <openbmc@lists.ozlabs.org>; Thu, 17 Dec 2026 11:29:54 -0500 (EST)
Date: Thu, 17 Dec 2026 11:29:53 -0500
From: Patrick Williams <patrick@stwcx.xyz>
To: OpenBMC List <openbmc@lists.ozlabs.org>
Subject: entity-manager: blacklist.json renamed to block-list.json
Message-ID: <ayQOAAjQM6g-qIHI@heinlein>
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
	protocol="application/pgp-signature"; boundary="29Z4LgdRsuO1tUso"
Content-Disposition: inline
X-Spam-Status: No, score=-10.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FROM_SUSPICIOUS_NTLD,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_PASS,SPF_PASS,T_PDS_OTHER_BAD_TLD autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--29Z4LgdRsuO1tUso
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

Hello,

As part of adopting inclusive naming[1] in OpenBMC, the fru-device block li=
st
file has been renamed:

    blacklist.json -> block-list.json

The JSON format is unchanged.

Changes:

  * entity-manager: fru-device now loads block-list.json by default and
    installs only that file. The legacy blacklist.json is still read as a
    fallback only when block-list.json is absent, to ease migration. [2]

  * openbmc/openbmc: all in-tree blacklist.json / blocklist.json files rena=
med
    to block-list.json, and the base entity-manager recipe now installs a
    downstream-provided file://block-list.json generically. [3]

Action required for downstream / out-of-tree layers:

Please migrate any custom block list to the new name rather than relying on=
 the
legacy fallback:

  * Rename blacklist.json (or blocklist.json) to block-list.json
  * Update SRC_URI / FILESEXTRAPATHS accordingly, e.g. SRC_URI +=3D
    "file://block-list.json"
  * Remove custom do_install logic that copies blacklist.json, if present. =
When
    using the meta-phosphor base recipe, providing file://block-list.json is
    sufficient and it will be installed to
    ${datadir}/entity-manager/block-list.json.

[1]: https://github.com/openbmc/docs/blob/master/CONTRIBUTING.md#inclusive-=
naming
[2]: https://github.com/openbmc/entity-manager/commit/4daa64dbb6b30b876943b=
8ff695ed6aaed8fd43b
[3]: https://github.com/openbmc/openbmc/commit/c5894d4eb4e576dd60b9c43e6ef9=
bf21b456e80e

I will also be making a change in entity-manager shortly to also remove
support for the `blacklist.json`.  Since this is a trivial file rename I
do not believe we need a lengthy migration plan.

--=20
Patrick Williams

--29Z4LgdRsuO1tUso
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iQJPBAABCAA5FiEEBGD9ii4LE9cNbqJBqwNHzC0AwRkFAmskDgAbFIAAAAAABAAO
bWFudTIsMi41KzEuMTIsMiwyAAoJEKsDR8wtAMEZ5RkP/RJKd4jtH0fwKOo/xnIe
QyFQG1h85zGIvZ+wImVj2KCifuxVi+ODHBUyL2OB9pR9TbOOI237Up2SgdrGLcI0
TAnOupQbD8K0P/agFuAuUGa6+hx9ewRoGY0SLc8ANJEwGzbV1IN5EeVqQ88ZMrJi
TKXxuIXjrj9BzFAscOvSDdkxQoCnQug0Wn0lEtjG+VYt4ZC+aYm8mcXOLj5bFkJP
EJc8fyfX34H7DVf9mMFlX6aFr11CdF+yIjCL11PED76r2WLBG8iabBKdRHYTS/1e
LjDm21JAMpISMABzfnwlC8OHf19SGejlJZxc/DYVXvl2/iwYdOIGOcNGnsPbT7lx
26WOE47l5v8mzEgmZVMKcRhQUslvJ4cUw07fEXzD6F+RWIfFwXgBxYT2e1j4MC8F
uEWUTw6Wiyblz/Feeeqy0qAn4K4C7n//qZr61ApzAedPPvH8tzT6PW3HzNEgPC6R
uuOwy+reyTrJR4ntxa4aQkSIBoNRdKUxsHwU7eVdAXqGsmScz32Az7t3PwqA5xud
0Zn5dc6hQNGNGqfgmqCnb5di+bdAQ2HkxWvl2pxQ8bBjuukeKr+Q1g8lB1FnG1Lj
ranSaILSb26jbl+FP6C+0fPp1Anr2hya6lU0HYEV0JmRi5DIjMvmTFb8LSth7YyE
x73tU4rvWhcz6L2pQzkldB5B
=G/6t
-----END PGP SIGNATURE-----

--29Z4LgdRsuO1tUso--

