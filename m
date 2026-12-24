Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13263606A31A
	for <openbmc@archiver.kernel.org>; Thu, 24 Dec 2026 10:24:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=jNaUqakU
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jw4jb26jfz30MY;
	Thu, 24 Dec 2026 21:24:35 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1798107875;
	cv=none; b=dgkMvXRpKJzJhW4nD6wb8OwWl3MyzH63ZbgohBgGE0X2y4I1EwZAG7ESmzRgqEk/fCdRiupIT3I41IonxcOGYrtMZ4bB20pyQ2k1nsZWyqbTpcnA9B2SplmWgmMnxtGNAz6I5yQAd+pRXpexWvvEA9upLZ4LNX1g2pZ7ZHaJnhOccYv/DxFDIy81KOehgrqQqjw7RJCg583V5G7gGRJxnQwl0NIvtRN+D4oU3ftBIJKfWM+rRXLrXv60JJEYyUuAQ3MBNmCio1QcJkac8R7JjG1XUHs6gF+P5MYBDPEiOARFpngdp5QsFy2cM6To05vWtkSO0QOPOrUjo/dcJGGnqQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1798107875; c=relaxed/relaxed;
	bh=uL73P5K2Y4Fa6DiklIwMM7onPQ2BPIWI27gJVJIZ9/I=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 MIME-Version:Content-Type; b=XZ2gzcqB/a+nmWnsMl797JXjL268Ule2umdVe4lI5yVKJZ7PC2DtBw6Sroj1YOgIlpoSjGQOIVlPBpwKEDdhbD37bSfgTHPwWVZNWoshbNr3mB7Wt/oXxfNA1/UrdUwXmlrKGPtMU5lALoGBsXJ+h5xtTx7LSf/aF9kQo40GoQyjFH/9jZF+vDH14ej/vI/6Nfpm9+EGgvzVq45eEfvhgb3Q4zhrFi8b4sY/uVx1T8iS/CmexiuzdZGPAdEc/lXQI733PSLnA663PGOVCEqcZepVOdN+OQGTqC89YK4gfnFpKmpjWXFbujzeloy6V8bMKIYDg1qrCdFnvDgwSyRenA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com; dkim=pass (2048-bit key; unprotected) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=jNaUqakU; dkim-atps=neutral; spf=pass (client-ip=185.246.84.56; helo=smtpout-02.galae.net; envelope-from=miquel.raynal@bootlin.com; receiver=lists.ozlabs.org) smtp.mailfrom=bootlin.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=jNaUqakU;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=bootlin.com (client-ip=185.246.84.56; helo=smtpout-02.galae.net; envelope-from=miquel.raynal@bootlin.com; receiver=lists.ozlabs.org)
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jw4jY41lbz2yQG
	for <openbmc@lists.ozlabs.org>; Thu, 24 Dec 2026 21:24:31 +1100 (AEDT)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 47CA91A1B31;
	Thu, 24 Dec 2026 10:24:26 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 0C8B8604ED;
	Thu, 24 Dec 2026 10:24:26 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 23807103C0F75;
	Thu, 24 Dec 2026 11:24:04 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1798107863; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 in-reply-to:references; bh=uL73P5K2Y4Fa6DiklIwMM7onPQ2BPIWI27gJVJIZ9/I=;
	b=jNaUqakUhovHgyI/szOzNrFSDdWKrBMQI0pG8IR7+BbYLaZSlQyCSN82OYAZXHWFJkuJJ8
	5Qt7GNpHbTertmKeoviH3smz9MceVkz9r+ipEzcO0dRv3zfKqRYbj3h7uVBG4HqYztxcTM
	YB/a8CMlTlijcOH8w38HmVQ8rucWmPr+9NWC0OFd2jI2NiCsjE8JBK1yIT3J3BMkHU7QRu
	sPr3fVxEGUPFnZOGUsLYSKGp4dVWVO9/fbdj2r/P9UEjy6Er6xOSCvV6Hpq7OjO5XGgKjO
	mWw4xUQkdpl97cTF3P3Wx3gZ9N7RJSSuQp1lTn+z/UMwmNVVM9NEzFQCfsRCMw==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: <Takahiro.Kuwano@infineon.com>
Cc: <mwalle@kernel.org>,  <broonie@kernel.org>,  <liang.yang@amlogic.com>,
  <feng.chen@amlogic.com>,  <xianwei.zhao@amlogic.com>,  <han.xu@nxp.com>,
  <conor.dooley@microchip.com>,  <valentina.fernandezalanis@microchip.com>,
  <daire.mcnamara@microchip.com>,  <haibo.chen@nxp.com>,
  <jyanchou@realtek.com>,  <eleanor.lin@realtek.com>,
  <mcoquelin.stm32@gmail.com>,  <alexandre.torgue@foss.st.com>,
  <pratyush@kernel.org>,  <richard@nod.at>,  <vigneshr@ti.com>,
  <tudor.ambarus@linaro.org>,  <rostedt@goodmis.org>,
  <mhiramat@kernel.org>,  <mathieu.desnoyers@efficios.com>,
  <nicolas.ferre@microchip.com>,  <alexandre.belloni@bootlin.com>,
  <claudiu.beznea@tuxon.dev>,  <matthias.bgg@gmail.com>,
  <angelogioacchino.delregno@collabora.com>,  <yogeshgaur.83@gmail.com>,
  <chris.packham@alliedtelesis.co.nz>,  <j.neuschaefer@gmx.net>,
  <michal.simek@amd.com>,  <thomas.petazzoni@bootlin.com>,
  <alvinzhou@mxic.com.tw>,  <chengminglin@mxic.com.tw>,
  <linux-spi@vger.kernel.org>,  <linux-kernel@vger.kernel.org>,
  <linux-amlogic@lists.infradead.org>,  <imx@lists.linux.dev>,
  <linux-riscv@lists.infradead.org>,
  <linux-stm32@st-md-mailman.stormreply.com>,
  <linux-arm-kernel@lists.infradead.org>,  <linux-mtd@lists.infradead.org>,
  <linux-trace-kernel@vger.kernel.org>,
  <linux-mediatek@lists.infradead.org>,  <openbmc@lists.ozlabs.org>
Subject: Re: [PATCH RFC v2 00/35] spi: spi-mem: Express the dummy phase
 using cycles when relevant
In-Reply-To: <MA9PR03MB6724383B85555A20BB0A3B54A19326A@MA9PR03MB672438.eurprd03.prod.outlook.com>
	(Takahiro Kuwano's message of "Thu, 24 Dec 2026 09:17:37 +0000")
References: <20261127-macronix-upstreaming-spi-mem-cycles-v2-0-5c93f5e5d630@bootlin.com>
	<DNNQUB3190DU.YL4SFPAJ2L4Z@kernel.org> <87qzffaqit.fsf@bootlin.com>
	<DNNRP55XDJQT.WUB3Z2UN2OVW@kernel.org> <87ld5mc329.fsf@bootlin.com>
	<DNNY8STV3M9W.7BO68LKN6R56@kernel.org> <87a4m2bl37.fsf@bootlin.com>
	<MA9PR03MB6724383B85555A20BB0A3B54A19326A@MA9PR03MB672438.eurprd03.prod.outlook.com>
User-Agent: mu4e 1.12.12; emacs 30.2
Date: Thu, 24 Dec 2026 11:24:03 +0100
Message-ID: <874ic3564c.fsf@bootlin.com>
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
Content-Type: text/plain
X-Last-TLS-Session-Version: TLSv1.3
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


>> >>>>> That being said, there is another angle to this: mode bits. At the
>> >>>>> moment, spi-nor just conflate both phases into the dummy phase,
>> >>>>> assuming they are only used for xip, which we don't support or ever
>> >>>>> intent to support. *But* the jedec standard says the controller
>> >>>>> shall tristate their output during dummy cycles, so they are not
>> >>>>> just wait states but also a turnaround time for bidirectional signal
>> >>>>> lines (so you don't have two drivers on one signal line). So if a
>> >>>>> controller will tristate it's output the (conflated) mode bits might
>> >>>>> sample as random values. Thus I think we must not conflate the mode
>> >>>>> cycles and the dummy cycles. During mode cycles the controller has
>> >>>>> to drive a known value on the bus; that is also what the standard
>
> Yes, this is a known issue. During 1-4-4 read, if the last 4 address
> bits match with the pattern, the device enters continuous mode [1].

Aouch.

This would require a lot more than just identifying the mode bits. It
requires a buffer attached to the dummy operation or, as hinted on the
wepage, 16 byte aligned reads (which is mostly fine in Linux I guess).

I will have a look this afternoon, I saw the Cadence xspi also seems to
support mode bits. We will see if I can do something useful with it.

