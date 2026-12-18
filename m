Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7269F606A32F
	for <openbmc@archiver.kernel.org>; Sun, 20 Dec 2026 00:31:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g35rYq0u
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jsMlJ1lZzz30hr;
	Sun, 20 Dec 2026 11:31:40 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797585405;
	cv=none; b=YIdiXVxRSD3MjNrZftJNcRoFIWZVb4h4Hqa1B32W+3gPDwhL92LyblxFR8UEQN8u8df+7j7PV7MDM2UXx3cbsPoPZ8iOMSTqZDKWCDkRGMxRnDitHgCazvtJz6bo4a0pM2+0NjEiNvsAp2YIjs2nNCuGSP3SkwqWzPSmRJzX0/nJVZTVlwAGNnpW07kyPjXEncrlYD8+pkJolpF0fdiMZushLHNGg1KyuT6plDblAgi2Gln5A8M9oGr3DHyX95zr0fqSE2Rr9ALc7zZk5R9DHuglA8jjK+T1aFsIfwp5MwdAC2NidNwq/dYrjCaCIsFjQCkke91/VnvZ2xx4CSzkRQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797585405; c=relaxed/relaxed;
	bh=6zea5SExVI+lv0RCjDuEHhZAo7dMb9FUUICEyLLIuGg=;
	h=Mime-Version:Content-Type:Date:Message-Id:From:To:Subject:Cc:
	 References:In-Reply-To; b=C84SQI0Tfrnu+a25Egw/mIj9fmp/XiJNGNqryT4D7V02IA3oRq9GO6v13bSGVhhoYScuur76pzthEffVvz4EhK8l/Y+CToq52WAqW08lc/430rtH7iZ0YdNvmnHxjtNeiFfxu9Sfg0IPFfl8hTxjqijCLg7MJA/Ez5e6fSY1PhIOfQSIDRuesVYWGhaFG7VXpgzkdM4ww21cMFTwvnOmd1sEyWvq0PNek1KnnpTgxRRU3T2jkUdIzcJIgwUdsY/RQV9WWkCenbW0d/Zj8ynybseAUM1Im1nDzBQjg5uu8fzL98pJWfjAJjJp/M56vQXGuJQvJ6xeRibSBmbOycFBUw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g35rYq0u; dkim-atps=neutral; spf=pass (client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org; envelope-from=mwalle@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g35rYq0u;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org; envelope-from=mwalle@kernel.org; receiver=lists.ozlabs.org)
Received: from tor.source.kernel.org (tor.source.kernel.org [IPv6:2600:3c04:e001:324:0:1991:8:25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with UTF8SMTPS id 4jrMV43rvrz3bWn
	for <openbmc@lists.ozlabs.org>; Fri, 18 Dec 2026 20:16:44 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with UTF8SMTP id 7B9E6605F4;
	Fri, 18 Dec 2026 09:16:41 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 7D4221F000D9;
	Fri, 18 Dec 2026 09:16:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797585401;
	bh=6zea5SExVI+lv0RCjDuEHhZAo7dMb9FUUICEyLLIuGg=;
	h=Date:From:To:Subject:Cc:References:In-Reply-To;
	b=g35rYq0uMB1mZgig9cATTpXpWAKzydxdTRlw6BxPvZKVzms/WwcAR0qlKIgh7yif1
	 NWkvV/XVRy5P1m9ls2IOpHwO/LKx2VxaJT0OFDol6n/gQEgSOzEN0utXshKakCuPIl
	 AkpxuifHsP+Fdb8lncMaD6zICZUp32nMDCJgbbVFJDQ1/+dsuGOS6ty4stWUOPUUPM
	 1getq5H54hoTpyPVkEruamVs/fp+rTbAv6eyV2JPtNzMWCh0RNFqb09FzoWi7D2inN
	 JlX8luZVdI4TPW64qreMgwTRxVRdDm6avVIEcXXuSIakSJ7LT+o2fgRSNnjl5UhK7I
	 Yklnaj2edrglg==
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
 boundary=09b14810a6533e913a559bb1f07d0454e691986721cbfa0d4b01c20b53c1;
 micalg=pgp-sha384; protocol="application/pgp-signature"
Date: Fri, 18 Dec 2026 10:16:36 +0100
Message-Id: <DNNQUB3190DU.YL4SFPAJ2L4Z@kernel.org>
From: "Michael Walle" <mwalle@kernel.org>
To: "Miquel Raynal" <miquel.raynal@bootlin.com>, "Mark Brown"
 <broonie@kernel.org>, "Liang Yang" <liang.yang@amlogic.com>, "Feng Chen"
 <feng.chen@amlogic.com>, "Xianwei Zhao" <xianwei.zhao@amlogic.com>, "Han
 Xu" <han.xu@nxp.com>, "Conor Dooley" <conor.dooley@microchip.com>,
 "Valentina Fernandez" <valentina.fernandezalanis@microchip.com>, "Daire
 McNamara" <daire.mcnamara@microchip.com>, "Haibo Chen"
 <haibo.chen@nxp.com>, "Jyan Chou" <jyanchou@realtek.com>, "Yu-Chun Lin"
 <eleanor.lin@realtek.com>, "Maxime Coquelin" <mcoquelin.stm32@gmail.com>,
 "Alexandre Torgue" <alexandre.torgue@foss.st.com>, "Pratyush Yadav"
 <pratyush@kernel.org>, "Takahiro Kuwano" <takahiro.kuwano@infineon.com>,
 "Richard Weinberger" <richard@nod.at>, "Vignesh Raghavendra"
 <vigneshr@ti.com>, "Tudor Ambarus" <tudor.ambarus@linaro.org>, "Steven
 Rostedt" <rostedt@goodmis.org>, "Masami Hiramatsu" <mhiramat@kernel.org>,
 "Mathieu Desnoyers" <mathieu.desnoyers@efficios.com>, "Nicolas Ferre"
 <nicolas.ferre@microchip.com>, "Alexandre Belloni"
 <alexandre.belloni@bootlin.com>, "Claudiu Beznea"
 <claudiu.beznea@tuxon.dev>, "Matthias Brugger" <matthias.bgg@gmail.com>,
 "AngeloGioacchino Del Regno" <angelogioacchino.delregno@collabora.com>,
 "Yogesh Gaur" <yogeshgaur.83@gmail.com>, "Chris Packham"
 <chris.packham@alliedtelesis.co.nz>, =?utf-8?q?Jonathan_Neusch=C3=A4fer?=
 <j.neuschaefer@gmx.net>, "Michal Simek" <michal.simek@amd.com>
Subject: Re: [PATCH RFC v2 00/35] spi: spi-mem: Express the dummy phase
 using cycles when relevant
Cc: "Thomas Petazzoni" <thomas.petazzoni@bootlin.com>, "Alvin Zhou"
 <alvinzhou@mxic.com.tw>, "Cheng Ming Lin" <chengminglin@mxic.com.tw>,
 <linux-spi@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
 <linux-amlogic@lists.infradead.org>, <imx@lists.linux.dev>,
 <linux-riscv@lists.infradead.org>,
 <linux-stm32@st-md-mailman.stormreply.com>,
 <linux-arm-kernel@lists.infradead.org>, <linux-mtd@lists.infradead.org>,
 <linux-trace-kernel@vger.kernel.org>, <linux-mediatek@lists.infradead.org>,
 <openbmc@lists.ozlabs.org>
X-Mailer: aerc 0.20.0
References: <20261127-macronix-upstreaming-spi-mem-cycles-v2-0-5c93f5e5d630@bootlin.com>
In-Reply-To: <20261127-macronix-upstreaming-spi-mem-cycles-v2-0-5c93f5e5d630@bootlin.com>
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--09b14810a6533e913a559bb1f07d0454e691986721cbfa0d4b01c20b53c1
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8

On Fri Nov 27, 2026 at 3:22 PM CET, Miquel Raynal wrote:
> SPI NOR SFDP data gives dummy cycles. SPI NAND devices express the dummy
> phase using cycles as well. Those numbers are converted to bytes, then
> passed to the spi and spi-mem controller drivers. A non-negligible
> amount of those controller drivers convert bytes into cycles before
> programming the registers.
>
> When the conversions are lossless, it is not a big deal, just time
> spent. However these silent conversions sometimes hide bugs and
> sometimes also prevent using certain chips/configurations, as recently
> reported on Macronix 1-1-8 chips requiring 20 cycles. Not all
> controllers can do that, but the ones that can, would anyway reject
> those chips.

Did you read the past discussion [1] about this? I'd like to re-ask
the question if we need the dummy bus width and dtr properties at
all. I'm still convinced you only need the number of (full!) clock
cycles between the address and data phase. The standard says that
the controller shall tristate it's outputs during these cycles. If
I'm understanding your last reply here correct, you're about to go
into that direction, right?

That being said, there is another angle to this: mode bits. At the
moment, spi-nor just conflate both phases into the dummy phase,
assuming they are only used for xip, which we don't support or ever
intent to support. *But* the jedec standard says the controller
shall tristate their output during dummy cycles, so they are not
just wait states but also a turnaround time for bidirectional signal
lines (so you don't have two drivers on one signal line). So if a
controller will tristate it's output the (conflated) mode bits might
sample as random values. Thus I think we must not conflate the mode
cycles and the dummy cycles. During mode cycles the controller has
to drive a known value on the bus; that is also what the standard
says. If you prepare such a large series, I think it makes sense to
then have both a ncycles for dummy and ncycles for the mode. For
both, buswidth and dtr should be ignored. If I read the standard
correct, it assumes the mode bit width follows the bit width of the
address phase.

-michael

[1] https://lore.kernel.org/linux-mtd/f647e713a65f5d3f0f2e3af95c4d0a89@wall=
e.cc/

--09b14810a6533e913a559bb1f07d0454e691986721cbfa0d4b01c20b53c1
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iKgEABMJADAWIQTIVZIcOo5wfU/AngkSJzzuPgIf+AUCayT59RIcbXdhbGxlQGtl
cm5lbC5vcmcACgkQEic87j4CH/gMMAF/U0jRZ+fVw8z5npONQu1ASLox41FTE4iE
GpLbsiFeFEjaOAoIQxWh9ebRzsh1EevfAXkBmixAyj9Z0cH03dzwLrLceL+oauOD
qQhowp9G9MGnuPdwwe0kIKG3n61naYnS/30=
=k6KU
-----END PGP SIGNATURE-----

--09b14810a6533e913a559bb1f07d0454e691986721cbfa0d4b01c20b53c1--

