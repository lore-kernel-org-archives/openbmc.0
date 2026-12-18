Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2D3E606A32F
	for <openbmc@archiver.kernel.org>; Sun, 20 Dec 2026 00:22:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cis/LtXg
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jsMWq5RyZz3bpW;
	Sun, 20 Dec 2026 11:21:43 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797585640;
	cv=none; b=oUYeil2myLZYgTdsdBR+H9drRS0/jPXc6P1bVOL2crw8T70iu3xFNqPSPZmuF/oSV1pjRc7lOkRoxLNdzwyW+X++Zzp1lPOCyyygVxVX83x439oQJ6v1dAc7rnRFSMMzpiq1Mh1iBKZ/mD1R1Sd8ifqM6ws0Xv/BPaJG/+h4+UYTwWB1DHiL4g/GsIo8D7OFsdm5DM1ab2ZLhD2xvQEAaXR5D8Y49bI6aOS9xRj764aXkc//pQ0TOyf+YBEZCX0oZz9m3MsOn2g+roPvYjbsLVABeXVcFLCcy7kf9Kp/f+RClWNnbIS6tDrlxzV2QGK0obPUlev67h9kY09EE8E5MQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797585640; c=relaxed/relaxed;
	bh=J8UnPP3YjI78b2uxN/2WDu75KD8FmEiZwKu8eKW10KA=;
	h=Mime-Version:Content-Type:Date:Message-Id:Subject:Cc:From:To:
	 References:In-Reply-To; b=JDvssiED42uepuwq0I2R3lUBuJ5x6Zzd7lyA4G3HdDY5TmfscmayHlBJvB4DrRhmzUkt3ePooDz3HtM7MXQbMgI67Clov0V4pVKUe63NM1fm9HFYROpGM2SmZbAnpNevijjJ48mXHTbOK0NOORwPXm3QRBbO9jH1IZG6fImsy5X5/9VHbPLQvn/iPBjJeQlEJgcsF/HE/UoAaL41vBNr9rQ92xF+20u1gTOzuCg1dW5lrAIx4ZGWbhD2G8PLKSEP2BXDGJN22M79lSKxDAAWumcAkeIh72YJ9zy8t5gIte3Lm7RACY6Q/hSYwvq6ZcPVPmfuH/vWji9dn9gFYXnHzA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cis/LtXg; dkim-atps=neutral; spf=pass (client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org; envelope-from=mwalle@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cis/LtXg;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org; envelope-from=mwalle@kernel.org; receiver=lists.ozlabs.org)
Received: from tor.source.kernel.org (tor.source.kernel.org [IPv6:2600:3c04:e001:324:0:1991:8:25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with UTF8SMTPS id 4jrMZc1vryz3bWn
	for <openbmc@lists.ozlabs.org>; Fri, 18 Dec 2026 20:20:40 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with UTF8SMTP id 1E74E60A01;
	Fri, 18 Dec 2026 09:20:38 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 1F9451F000D9;
	Fri, 18 Dec 2026 09:20:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797585637;
	bh=J8UnPP3YjI78b2uxN/2WDu75KD8FmEiZwKu8eKW10KA=;
	h=Date:Subject:Cc:From:To:References:In-Reply-To;
	b=cis/LtXgpzUT54t5poyft1mtLDkDFEOY+BInHEVwlt3P0S+RZSHubRTEEb/NPs54Q
	 yBxZpOggvPTI6C60IPO2hTrX7z9e6s60QFgUHRO7PCYUeY2qTP9akh9RFa+LnkS9aN
	 tL+Y1/dADOnajr0g9dWmWQXcayWVEDTlth8rTlCPXGYoiBIPWIl+IgMJ8MaophhSSa
	 iyfDxuLZbyC27J+S0ZBrosgjJbT2TjNvKcFNLGteqzmEv4czdW28fEonapSiG0dZRC
	 Jq1A3e4NTQAZgLR4qNj+b7dELkH1sTkaiHgzugvRpLYT3UGeD1YXfSiWMs435ZsiDR
	 gvKgDV5D+5gEg==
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
Mime-Version: 1.0
Content-Type: multipart/signed;
 boundary=7de829e1dd61b5c69c0037086787564d557fbc0d841a981df4fabbc171db;
 micalg=pgp-sha384; protocol="application/pgp-signature"
Date: Fri, 18 Dec 2026 10:20:34 +0100
Message-Id: <DNNQXC1E6BKJ.AR4MJBJ74KZX@kernel.org>
Subject: Re: [PATCH RFC v2 04/35] spi: spi-mem: Sanitize mixed DTR modes
Cc: "Mark Brown" <broonie@kernel.org>, "Liang Yang"
 <liang.yang@amlogic.com>, "Feng Chen" <feng.chen@amlogic.com>, "Xianwei
 Zhao" <xianwei.zhao@amlogic.com>, "Han Xu" <han.xu@nxp.com>, "Conor Dooley"
 <conor.dooley@microchip.com>, "Valentina Fernandez"
 <valentina.fernandezalanis@microchip.com>, "Daire McNamara"
 <daire.mcnamara@microchip.com>, "Haibo Chen" <haibo.chen@nxp.com>, "Jyan
 Chou" <jyanchou@realtek.com>, "Yu-Chun Lin" <eleanor.lin@realtek.com>,
 "Maxime Coquelin" <mcoquelin.stm32@gmail.com>, "Alexandre Torgue"
 <alexandre.torgue@foss.st.com>, "Pratyush Yadav" <pratyush@kernel.org>,
 "Takahiro Kuwano" <takahiro.kuwano@infineon.com>, "Richard Weinberger"
 <richard@nod.at>, "Vignesh Raghavendra" <vigneshr@ti.com>, "Tudor Ambarus"
 <tudor.ambarus@linaro.org>, "Steven Rostedt" <rostedt@goodmis.org>, "Masami
 Hiramatsu" <mhiramat@kernel.org>, "Mathieu Desnoyers"
 <mathieu.desnoyers@efficios.com>, "Nicolas Ferre"
 <nicolas.ferre@microchip.com>, "Alexandre Belloni"
 <alexandre.belloni@bootlin.com>, "Claudiu Beznea"
 <claudiu.beznea@tuxon.dev>, "Matthias Brugger" <matthias.bgg@gmail.com>,
 "AngeloGioacchino Del Regno" <angelogioacchino.delregno@collabora.com>,
 "Yogesh Gaur" <yogeshgaur.83@gmail.com>, "Chris Packham"
 <chris.packham@alliedtelesis.co.nz>, =?utf-8?q?Jonathan_Neusch=C3=A4fer?=
 <j.neuschaefer@gmx.net>, "Michal Simek" <michal.simek@amd.com>, "Thomas
 Petazzoni" <thomas.petazzoni@bootlin.com>, "Alvin Zhou"
 <alvinzhou@mxic.com.tw>, "Cheng Ming Lin" <chengminglin@mxic.com.tw>,
 <linux-spi@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
 <linux-amlogic@lists.infradead.org>, <imx@lists.linux.dev>,
 <linux-riscv@lists.infradead.org>,
 <linux-stm32@st-md-mailman.stormreply.com>,
 <linux-arm-kernel@lists.infradead.org>, <linux-mtd@lists.infradead.org>,
 <linux-trace-kernel@vger.kernel.org>, <linux-mediatek@lists.infradead.org>,
 <openbmc@lists.ozlabs.org>
From: "Michael Walle" <mwalle@kernel.org>
To: "Miquel Raynal" <miquel.raynal@bootlin.com>, "Bough Chen"
 <haibo.chen@oss.nxp.com>
Content-Transfer-Encoding: quoted-printable
X-Mailer: aerc 0.20.0
References: <20261127-macronix-upstreaming-spi-mem-cycles-v2-0-5c93f5e5d630@bootlin.com> <20261127-macronix-upstreaming-spi-mem-cycles-v2-4-5c93f5e5d630@bootlin.com> <20261130103040.4yj5iue7j4hkmxnm@shlinux89> <875wxe37ue.fsf@bootlin.com>
In-Reply-To: <875wxe37ue.fsf@bootlin.com>
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--7de829e1dd61b5c69c0037086787564d557fbc0d841a981df4fabbc171db
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8

On Mon Nov 30, 2026 at 11:57 AM CET, Miquel Raynal wrote:
>
>>> +	/* xD-xS-xS is not allowed */
>>
>> better change the comment to xD-xS-xS-xS, add dummy inside.
>
> I have mixed feelings about this, I think SPI NOR maintainers prefer the
> more common triptych.

Yeah, esp. because the jedec standard also uses that format. That
being said, I had to look twice if that is not a typo. Maybe replace
the four-tuple with a "only dummy cycles in DTR aren't allowed"
or similar. But as I said in my previous reply, this field should be
ignored anyway - or be checked that it is always false.

-michael

--7de829e1dd61b5c69c0037086787564d557fbc0d841a981df4fabbc171db
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iKgEABMJADAWIQTIVZIcOo5wfU/AngkSJzzuPgIf+AUCayT64hIcbXdhbGxlQGtl
cm5lbC5vcmcACgkQEic87j4CH/iZiAF9Hh8VsesNqtT0s3/7RxbEN0x77/a9ZSH4
hTqT2B8IfYjKTq0OmSzGoIsqLXKz+nqyAYCz4269sZiVjS+mqFsyKAVSsBYSQ4uK
3yzbkH0fpl204Nrl1kjq1KEYObR2o0N1kCE=
=yno+
-----END PGP SIGNATURE-----

--7de829e1dd61b5c69c0037086787564d557fbc0d841a981df4fabbc171db--

