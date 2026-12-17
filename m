Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 517A8606A31D
	for <openbmc@archiver.kernel.org>; Thu, 17 Dec 2026 17:18:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=tI57Pyrr
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jqyDF5XJdz3bmk;
	Fri, 18 Dec 2026 04:18:21 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797527901;
	cv=none; b=DfSBb52cGExo7P670OKk7BZDviOYUNCDSaAlQBDoi/ZejXwCaCCFZGMQ/iZR+U4LkW8MaqPngZvaHJIX7bbyyPLJCBqkqaZRmzvpCyeuVdT3ZNKf1DnedHjPSZAS9+JXaRHZD3N/B+Fqt6aJwbGkHdR5hxaIsza2EaGrwxXXqofD4QtCBDUuSvxrxoDy6vaal/FtYvzX8rmnvLQVVtVhuc4LrWiT4RWFtsPbo53Cg+AfwiSKGHkXnG04nsBERAmi6YqXRJwpRE+25wby6f8JYcDjFDOQKMc6A8R/lF5BMUhpCx9gA16STIhfgsCl1d2b7m340NOISKmBiD7IxrCCdg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797527901; c=relaxed/relaxed;
	bh=neK8ykxN0CLE3iDwU2OPLdqbUPb2ZoIcC4Mee9l4oxc=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 MIME-Version:Content-Type; b=nVL1VTXoKshjhVxigruXQDOcGkgipiIC55ZGgmC9qAOqZUiZgTnGeo49Ql08dY/lDLYIwMUR2jtnhZHt7FyEM7IwCHtKC+pptWfk1yT8KLHlS3nDIIunED4yYD8Cqf3SsaE3YOxSlh3sqGkTwfKJVZ0IsGtKhKT649z+XZcdcagCtaJM6hO+sTTabywnaxRwjveFRrQlLtc4hD3qoXKNCLmsPBRs2qGm9OKOxc77lpZeKhH4Fg6pG19gDxBrk9rKIjMuh4VsST4Nxl3LSWoqP0LL5DXuvoUJNLRGbByR921QGpb0Bj2ajVHkXE/H+DzP53/crgdZ4P9AXz9wvUX3Iw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com; dkim=pass (2048-bit key; unprotected) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=tI57Pyrr; dkim-atps=neutral; spf=pass (client-ip=185.246.85.4; helo=smtpout-03.galae.net; envelope-from=miquel.raynal@bootlin.com; receiver=lists.ozlabs.org) smtp.mailfrom=bootlin.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=tI57Pyrr;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=bootlin.com (client-ip=185.246.85.4; helo=smtpout-03.galae.net; envelope-from=miquel.raynal@bootlin.com; receiver=lists.ozlabs.org)
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jqyDD270Hz3bmM
	for <openbmc@lists.ozlabs.org>; Fri, 18 Dec 2026 04:18:18 +1100 (AEDT)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 6C2214E41A0E;
	Thu, 17 Dec 2026 17:18:13 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 176E860439;
	Thu, 17 Dec 2026 17:18:13 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 71883103C11C7;
	Thu, 17 Dec 2026 18:17:49 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797527886; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=neK8ykxN0CLE3iDwU2OPLdqbUPb2ZoIcC4Mee9l4oxc=;
	b=tI57PyrrDeYpkhO+JsvD19plbiIJSjSygiSHwv+Yu/JF6iyZpEzCT8KMPa0H3TyFF4hqto
	fo0ocbHjoBr7TbSsHSEi3JG19vx7IT0EZFYmYGito1eB/wfI/KkvXgLH5osuEJPSTw2tZH
	yO8ia3JjO02gpPZXODcsXZzYed2NTD9k3sJgl7ZnIJ76tSgVfY8R0FdVmsfWNYfV+w4nb4
	h2l5RMwMzuh8Rp0EcyKdq13Lchy1YAiJEH5FLp/sDN0G2CMWB7Kgl9dURgPYLO5fn3/TBE
	wpzyJUJtRBcM7cNajco5q4uM0x4fQDqOV4FvpaLtHgnCpnVsN+ngD0Kbf0f2oQ==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: Mark Brown <broonie@kernel.org>
Cc: Liang Yang <liang.yang@amlogic.com>,  Feng Chen <feng.chen@amlogic.com>,
  Xianwei Zhao <xianwei.zhao@amlogic.com>,  Han Xu <han.xu@nxp.com>,  Conor
 Dooley <conor.dooley@microchip.com>,  Valentina Fernandez
 <valentina.fernandezalanis@microchip.com>,  Daire McNamara
 <daire.mcnamara@microchip.com>,  Haibo Chen <haibo.chen@nxp.com>,  Jyan
 Chou <jyanchou@realtek.com>,  Yu-Chun Lin <eleanor.lin@realtek.com>,
  Maxime Coquelin <mcoquelin.stm32@gmail.com>,  Alexandre Torgue
 <alexandre.torgue@foss.st.com>,  Pratyush Yadav <pratyush@kernel.org>,
  Michael Walle <mwalle@kernel.org>,  Takahiro Kuwano
 <takahiro.kuwano@infineon.com>,  Richard Weinberger <richard@nod.at>,
  Vignesh Raghavendra <vigneshr@ti.com>,  Tudor Ambarus
 <tudor.ambarus@linaro.org>,  Steven Rostedt <rostedt@goodmis.org>,  Masami
 Hiramatsu <mhiramat@kernel.org>,  Mathieu Desnoyers
 <mathieu.desnoyers@efficios.com>,  Nicolas Ferre
 <nicolas.ferre@microchip.com>,  Alexandre Belloni
 <alexandre.belloni@bootlin.com>,  Claudiu Beznea
 <claudiu.beznea@tuxon.dev>,  Matthias Brugger <matthias.bgg@gmail.com>,
  AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
  Yogesh Gaur <yogeshgaur.83@gmail.com>,  Chris Packham
 <chris.packham@alliedtelesis.co.nz>,  Jonathan =?utf-8?Q?Neusch=C3=A4fer?=
 <j.neuschaefer@gmx.net>,  Michal Simek <michal.simek@amd.com>,  Thomas
 Petazzoni <thomas.petazzoni@bootlin.com>,  Alvin Zhou
 <alvinzhou@mxic.com.tw>,  Cheng Ming Lin <chengminglin@mxic.com.tw>,
  linux-spi@vger.kernel.org,  linux-kernel@vger.kernel.org,
  linux-amlogic@lists.infradead.org,  imx@lists.linux.dev,
  linux-riscv@lists.infradead.org,
  linux-stm32@st-md-mailman.stormreply.com,
  linux-arm-kernel@lists.infradead.org,  linux-mtd@lists.infradead.org,
  linux-trace-kernel@vger.kernel.org,  linux-mediatek@lists.infradead.org,
  openbmc@lists.ozlabs.org
Subject: Re: [PATCH RFC v2 00/35] spi: spi-mem: Express the dummy phase
 using cycles when relevant
In-Reply-To: <d95e931f-0521-42db-85ac-a4d1fc4018fd@sirena.org.uk> (Mark
	Brown's message of "Fri, 27 Nov 2026 15:03:39 +0000")
References: <20261127-macronix-upstreaming-spi-mem-cycles-v2-0-5c93f5e5d630@bootlin.com>
	<d95e931f-0521-42db-85ac-a4d1fc4018fd@sirena.org.uk>
User-Agent: mu4e 1.12.12; emacs 30.2
Date: Thu, 17 Dec 2026 18:17:48 +0100
Message-ID: <878q1nddxf.fsf@bootlin.com>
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
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Last-TLS-Session-Version: TLSv1.3
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Mark,

> Please do not stack serieses on top of of each other like this,
> especially not enormous ones like this.  It makes it far too difficult
> to track what is going on.

These were marked RFC, I didn't thought you would try to apply them, I
instead wanted to show off what was going on since it is a pretty
impacting series.

The series is now independent and has no more dependencies.

Based on the feedback I received, I decided to go a little bit further
and I would like to completely get rid of the notion of 'dummy byte'
which is a real pain and is mostly incorrect due to the concepts of
buswidth and DTR which are imprecise during those dummy cycles. Instead
of doing a partial transition like in the v2 of the RFC, I am now
preparing a complete transition. This means, each and every controller
driver that implements spi-mem operations is impacted.

At this stage the series is like this:
- 6 spi-mem changes to adapt the core to the concept of dummy cycle
- 66 convertion patches to use dummy cycles in all relevant spi-mem
  controller drivers
- 3 patches to convert SPI NOR and SPI NAND to producing dummy cycles
- 1 last patch entirely dropping support for dummy bytes

The series is big, but except the core changes (about 10 patches) which
are a bit thicker, the others are not so complex. I kind of dislike
partial transitions that last indefinitely, so I am more in favor of
keeping these patches grouped, but I know the feeling when receiving
'patch bombs' like that. So let me know how you think this should be
handled.

Thanks,
Miqu=C3=A8l

