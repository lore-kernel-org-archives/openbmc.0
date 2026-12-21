Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7C28606A31A
	for <openbmc@archiver.kernel.org>; Mon, 21 Dec 2026 16:47:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aL0pfCYK
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jtPLX2lxBz3c2G;
	Tue, 22 Dec 2026 03:47:16 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=172.105.4.254
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797871636;
	cv=none; b=D68HtNyiT6rLH78bx1Lo61Nr4OWQUGewGQuaAh4PpP0GeHf/tnFFWQ3NMuNPu7pjylk3WD7IjmDVP/i4FfyZtddG53M8TFaoJ12YFOPLc0DW+mu/QWmuJ3SuUy4b6dpUYSKY+pedY2jWCtVxRJ1GJO4vtKQJhkrDCu8+vxClKMgWj/ahG4CTEs8OIt9/skUN9dwdrK6IcHo9WHmnfNi8IJScjlx6T0K7LwplBtb3qNAHFxu54AFVCUql3fQm27c9pmJ07TrrmuacIkyX+6+hcMqgBHK5T8xkTDc7NqiotCMHJSzh5YSrRdJqL1YaCMed0+oDpocX8O3iEmSBEDglhA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797871636; c=relaxed/relaxed;
	bh=qNX2OCz9jDNxmuynrmTB/gvP2BoFVZQmFniNVBRE0SI=;
	h=Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To; b=EUlZWJ9qzFhYPydIMgng8e+gVU3prPqogOYewXFQL1EYtFmEdLAjNVbgw3T5KR3pcG76hoMnoLAjqppm0ikvmRqSDWUEBcNeYm1ARR/g+444znEUI7D3hcHNLQPOz8sYlPVUojKy7J//NCDpVN8YF4/CEoT3/j5k9BVwwijynW3dOth/0QMc/QSVhHfX1Kc9BIDdq9rmWuhkD7r6n4NSK/Y7srOXi2xaVr28ww/sSA5GD88jsX3kjWtepo3ycQDliSBnC9Hv1ptl5TB4+QzsZMxfNknFPqBHk91gzHN2q26mdSDfWjzDMxgKzFTZbg+3WVV21TvfcdziJAZiRMG/5A==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aL0pfCYK; dkim-atps=neutral; spf=pass (client-ip=172.105.4.254; helo=tor.source.kernel.org; envelope-from=broonie@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aL0pfCYK;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=172.105.4.254; helo=tor.source.kernel.org; envelope-from=broonie@kernel.org; receiver=lists.ozlabs.org)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jtPLW1bvfz2yCP
	for <openbmc@lists.ozlabs.org>; Tue, 22 Dec 2026 03:47:15 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 7059B612EF;
	Mon, 21 Dec 2026 16:47:12 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 09C681F000D9;
	Mon, 21 Dec 2026 16:47:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797871632;
	bh=qNX2OCz9jDNxmuynrmTB/gvP2BoFVZQmFniNVBRE0SI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=aL0pfCYKyLj328Tc6TZgLXgC0uIq36FOA/lSRPNNaP4nGoH0HKHGQafsym+ybOSaY
	 ZzRu1npjvZU64Ds4O1iMfQDOu8PlWzveW36DvNbKh7myrko1zx9ACOZBKI7Bfv97Jx
	 IGB791GzmwOf4yW/WrdMlgj2SLqZp8ZtIgGGb1fcz/Pa3fUy4NpsSHaC0hckLXrBhE
	 ojykWNHa+kzIwExHPgHxuo4Otk+bQgL1IiyBTnUFfwVXs6L4aCnYQmgVd1YA8k8qLD
	 WaDHvrWXLXqVThZbI+kTFW6UUN0DASelm2PmeiuQCygah1Yyu7Q/CLwD+LMMfx/Psv
	 n+F7KudWViZiQ==
Date: Mon, 21 Dec 2026 16:47:01 +0000
From: Mark Brown <broonie@kernel.org>
To: Miquel Raynal <miquel.raynal@bootlin.com>
Cc: Liang Yang <liang.yang@amlogic.com>, Feng Chen <feng.chen@amlogic.com>,
	Xianwei Zhao <xianwei.zhao@amlogic.com>, Han Xu <han.xu@nxp.com>,
	Conor Dooley <conor.dooley@microchip.com>,
	Valentina Fernandez <valentina.fernandezalanis@microchip.com>,
	Daire McNamara <daire.mcnamara@microchip.com>,
	Haibo Chen <haibo.chen@nxp.com>, Jyan Chou <jyanchou@realtek.com>,
	Yu-Chun Lin <eleanor.lin@realtek.com>,
	Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	Alexandre Torgue <alexandre.torgue@foss.st.com>,
	Pratyush Yadav <pratyush@kernel.org>,
	Michael Walle <mwalle@kernel.org>,
	Takahiro Kuwano <takahiro.kuwano@infineon.com>,
	Richard Weinberger <richard@nod.at>,
	Vignesh Raghavendra <vigneshr@ti.com>,
	Tudor Ambarus <tudor.ambarus@linaro.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	Masami Hiramatsu <mhiramat@kernel.org>,
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	Nicolas Ferre <nicolas.ferre@microchip.com>,
	Alexandre Belloni <alexandre.belloni@bootlin.com>,
	Claudiu Beznea <claudiu.beznea@tuxon.dev>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Yogesh Gaur <yogeshgaur.83@gmail.com>,
	Chris Packham <chris.packham@alliedtelesis.co.nz>,
	Jonathan =?iso-8859-1?Q?Neusch=E4fer?= <j.neuschaefer@gmx.net>,
	Michal Simek <michal.simek@amd.com>,
	Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
	Alvin Zhou <alvinzhou@mxic.com.tw>,
	Cheng Ming Lin <chengminglin@mxic.com.tw>,
	linux-spi@vger.kernel.org, linux-kernel@vger.kernel.org,
	linux-amlogic@lists.infradead.org, imx@lists.linux.dev,
	linux-riscv@lists.infradead.org,
	linux-stm32@st-md-mailman.stormreply.com,
	linux-arm-kernel@lists.infradead.org, linux-mtd@lists.infradead.org,
	linux-trace-kernel@vger.kernel.org,
	linux-mediatek@lists.infradead.org, openbmc@lists.ozlabs.org
Subject: Re: [PATCH RFC v2 00/35] spi: spi-mem: Express the dummy phase using
 cycles when relevant
Message-ID: <7d87de3c-c3b6-4b31-8d58-d978104fd0d7@sirena.org.uk>
References: <20261127-macronix-upstreaming-spi-mem-cycles-v2-0-5c93f5e5d630@bootlin.com>
 <d95e931f-0521-42db-85ac-a4d1fc4018fd@sirena.org.uk>
 <878q1nddxf.fsf@bootlin.com>
 <2a1bbc4a-63f9-40cd-89dc-91ea4f07b25e@sirena.org.uk>
 <878q1iaakj.fsf@bootlin.com>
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
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="r3V0OXfq9b/oOi2B"
Content-Disposition: inline
In-Reply-To: <878q1iaakj.fsf@bootlin.com>
X-Cookie: Love IS what it's cracked up to be.
X-Spam-Status: No, score=-7.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


--r3V0OXfq9b/oOi2B
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On Mon, Dec 21, 2026 at 04:59:56PM +0100, Miquel Raynal wrote:
> On 17/12/2026 at 18:22:50 GMT, Mark Brown <broonie@kernel.org> wrote:
> > On Thu, Dec 17, 2026 at 06:17:48PM +0100, Miquel Raynal wrote:

> >> These were marked RFC, I didn't thought you would try to apply them, I
> >> instead wanted to show off what was going on since it is a pretty
> >> impacting series.

> > I track everything with b4 review which works with things in git, and
> > frankly so many people are sending things in various states which can't
> > be applied that I'm just getting incredibly frustrated with the whole
> > idea anyway independently of any given series.

> I haven't transitioned to b4-review yet, looks like a great tool
> though. Maybe it would be worth asking Konstantin for some magic feature
> that sends a message to the author of a series you cannot apply and
> therefore breaks your workflow? LWN shows you've been very **very** busy

I did mention being able to reply to unapplied stuff from within the
tool to him already, though probably the message would be basically the
same as the one I sent you which I've been sending in this situation
since forever.

> during the 7.4 cycle by the way, congratulations!

There's still literally hundreds of serieses of backlog to get through
one way or another ATM :/

> So I guess I'll anyway try sending this massive 70-patch conversion
> series (still working on it), you'll tell me if you want it to be
> handled differently.

Sure, that sounds good - base it off -rc1 when that is released or
something.

--r3V0OXfq9b/oOi2B
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmspWAQACgkQJNaLcl1U
h9AIawf/VZvF3SWe23Xi37wFO0mNIYKO7zR5tpCTamuaco+/i04Z4YH1etHEpRx5
1fZbxP7DKw48bOlcHXLQVWBonQYoSCdnv3jxYAOs0pRDVzR3IE9bKdpHRAjbsSmo
kJw6WZJWTy0SaER6qyHNnM2pC+F4HM1AtR2mcZODx1MTg/uBQc1AU5hpdfMJK2LJ
7RdwuRAqUFUrtTUa8um+ZgKKn7J9zO/RtTEkkmL3sHNL8w53Py8wV8OF8ThpE3ly
hxwz1xLKdvUCDoZxTueMfOKKcthq4kwtS1wmUq7eVjVRzkIAFlM8qC8bB0weYfwr
MrLgumw+WOIK3M25eL0uLAIwYMX+rA==
=++fD
-----END PGP SIGNATURE-----

--r3V0OXfq9b/oOi2B--

