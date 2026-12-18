Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35E29606A331
	for <openbmc@archiver.kernel.org>; Fri, 18 Dec 2026 16:38:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=QieJ8Mkc
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jrYJC0CYvz3brm;
	Sat, 19 Dec 2026 03:38:51 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797611930;
	cv=none; b=AiO4UmM6cr5WrVC6FtaTuXcNzubZLYrOuFYBGp4bV05gAVFo7QzgfqKoawdnYded459wX8qS6m09BSmNGWGHEoig3GwecRO1rhrtkDFUrH+len3iuXKjw4ibhthjH4bEJdWAo5wYtzrpYCesolfi0tGPvaBsi75DCyb/b5Y8ZjuZJYiglg4SmLMkfEZM/uIeiSl5wq5VAuxAd3rHLvHN0aXf8zSrhrWkVG63zf90SzqDgtJ3MaXVlw4tvJjuJw/Y/CrRFtXvH2x9NosuDpvgjEzfPY5d4gZgCG2j1xJORuohG/FZVnZoaMrDvHhp2ANSqXpYZdEQbKxspfisWjceQQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797611930; c=relaxed/relaxed;
	bh=8zWBDd8wFY88C84V6rwppxleB1Kypup8J+FE6htg5NQ=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 MIME-Version:Content-Type; b=lI4l1Y/LK3Og1J+qD5uUuO/pALRMGVoY5Ts1mgWHuns+Hix2nRIXTj9meGWcYPuunUStl3Y/7VyRg4K99VDPeXeaA+8yusuDhY0fb1hIVNh73CB6VeYVXBO9a5AZXYprJY6rL6yHjA7rCewNAf0saa4sfRDX8ecNtwysgeDGeHJ8gxT2xasCPCZZQqZUJZBuU25C3bMXDPOhGU6cbWW8pGES5RtBEdRruCZXLIKXkh8Axia/kW1kgODuWMHx1cBtRKVFjP5yV33wZCGyGVh8ZEx2OPXQmo1lKoshxSJD7mgFyblfTtWxwXKNsZNoz/T1R2ktLxAULt4hQaOiFP1KVA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com; dkim=pass (2048-bit key; unprotected) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=QieJ8Mkc; dkim-atps=neutral; spf=pass (client-ip=185.246.84.56; helo=smtpout-02.galae.net; envelope-from=miquel.raynal@bootlin.com; receiver=lists.ozlabs.org) smtp.mailfrom=bootlin.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=QieJ8Mkc;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=bootlin.com (client-ip=185.246.84.56; helo=smtpout-02.galae.net; envelope-from=miquel.raynal@bootlin.com; receiver=lists.ozlabs.org)
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jrYJ92JPkz30V6
	for <openbmc@lists.ozlabs.org>; Sat, 19 Dec 2026 03:38:47 +1100 (AEDT)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 2089B1A1B15;
	Fri, 18 Dec 2026 16:38:43 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id DE74B6044E;
	Fri, 18 Dec 2026 16:38:42 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id D93A9103C1ABE;
	Fri, 18 Dec 2026 17:38:21 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797611916; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 in-reply-to:references; bh=8zWBDd8wFY88C84V6rwppxleB1Kypup8J+FE6htg5NQ=;
	b=QieJ8MkcOj1xy+ZrLybdmIdnPWsX4O81utalpHoFlb9/zXKwAXCuf8guhpqx/xzwkH7QXr
	KSptXs5bqYlEcPm/2eOeAHKtkbsahTPg068GvuMlIA9DwNSwhDIhexlxUQ0/xVoum9APa/
	LBknN4n9gCCtOI8Gso2ByWuNVEtWu9sR6VeJrDKFxBcjJxuOeFd5WxIdN4htUVHbuqxQVg
	brYnfJMkvhRP8f/y9Sy8S/+YtHZiVhS2W/jX/tOwZZ2XVk3zsNQBjKKpizRyj6Id0qF6H1
	d5FBakU1X972ObT4W9DRuQ7yk5/XKKDKuWw1tJB8uPXvaRFu2IXp0sIWZdKj4A==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: "Michael Walle" <mwalle@kernel.org>
Cc: "Mark Brown" <broonie@kernel.org>,  "Liang Yang"
 <liang.yang@amlogic.com>,  "Feng Chen" <feng.chen@amlogic.com>,  "Xianwei
 Zhao" <xianwei.zhao@amlogic.com>,  "Han Xu" <han.xu@nxp.com>,  "Conor
 Dooley" <conor.dooley@microchip.com>,  "Valentina Fernandez"
 <valentina.fernandezalanis@microchip.com>,  "Daire McNamara"
 <daire.mcnamara@microchip.com>,  "Haibo Chen" <haibo.chen@nxp.com>,  "Jyan
 Chou" <jyanchou@realtek.com>,  "Yu-Chun Lin" <eleanor.lin@realtek.com>,
  "Maxime Coquelin" <mcoquelin.stm32@gmail.com>,  "Alexandre Torgue"
 <alexandre.torgue@foss.st.com>,  "Pratyush Yadav" <pratyush@kernel.org>,
  "Takahiro Kuwano" <takahiro.kuwano@infineon.com>,  "Richard Weinberger"
 <richard@nod.at>,  "Vignesh Raghavendra" <vigneshr@ti.com>,  "Tudor
 Ambarus" <tudor.ambarus@linaro.org>,  "Steven Rostedt"
 <rostedt@goodmis.org>,  "Masami Hiramatsu" <mhiramat@kernel.org>,
  "Mathieu Desnoyers" <mathieu.desnoyers@efficios.com>,  "Nicolas Ferre"
 <nicolas.ferre@microchip.com>,  "Alexandre Belloni"
 <alexandre.belloni@bootlin.com>,  "Claudiu Beznea"
 <claudiu.beznea@tuxon.dev>,  "Matthias Brugger" <matthias.bgg@gmail.com>,
  "AngeloGioacchino Del Regno" <angelogioacchino.delregno@collabora.com>,
  "Yogesh Gaur" <yogeshgaur.83@gmail.com>,  "Chris Packham"
 <chris.packham@alliedtelesis.co.nz>,  Jonathan =?utf-8?Q?Neusch=C3=A4fer?=
 <j.neuschaefer@gmx.net>,  "Michal Simek" <michal.simek@amd.com>,  "Thomas
 Petazzoni" <thomas.petazzoni@bootlin.com>,  "Alvin Zhou"
 <alvinzhou@mxic.com.tw>,  "Cheng Ming Lin" <chengminglin@mxic.com.tw>,
  <linux-spi@vger.kernel.org>,  <linux-kernel@vger.kernel.org>,
  <linux-amlogic@lists.infradead.org>,  <imx@lists.linux.dev>,
  <linux-riscv@lists.infradead.org>,
  <linux-stm32@st-md-mailman.stormreply.com>,
  <linux-arm-kernel@lists.infradead.org>,  <linux-mtd@lists.infradead.org>,
  <linux-trace-kernel@vger.kernel.org>,
  <linux-mediatek@lists.infradead.org>,  <openbmc@lists.ozlabs.org>
Subject: Re: [PATCH RFC v2 00/35] spi: spi-mem: Express the dummy phase
 using cycles when relevant
In-Reply-To: <DNNY8STV3M9W.7BO68LKN6R56@kernel.org> (Michael Walle's message
	of "Fri, 18 Dec 2026 16:04:40 +0100")
References: <20261127-macronix-upstreaming-spi-mem-cycles-v2-0-5c93f5e5d630@bootlin.com>
	<DNNQUB3190DU.YL4SFPAJ2L4Z@kernel.org> <87qzffaqit.fsf@bootlin.com>
	<DNNRP55XDJQT.WUB3Z2UN2OVW@kernel.org> <87ld5mc329.fsf@bootlin.com>
	<DNNY8STV3M9W.7BO68LKN6R56@kernel.org>
User-Agent: mu4e 1.12.12; emacs 30.2
Date: Fri, 18 Dec 2026 17:38:20 +0100
Message-ID: <87a4m2bl37.fsf@bootlin.com>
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

On 18/12/2026 at 16:04:40 +01, "Michael Walle" <mwalle@kernel.org> wrote:

> On Fri Dec 18, 2026 at 11:10 AM CET, Miquel Raynal wrote:
>> On 18/12/2026 at 10:56:53 +01, "Michael Walle" <mwalle@kernel.org> wrote:
>>
>>> On Fri Dec 18, 2026 at 10:26 AM CET, Miquel Raynal wrote:
>>>>> That being said, there is another angle to this: mode bits. At the
>>>>> moment, spi-nor just conflate both phases into the dummy phase,
>>>>> assuming they are only used for xip, which we don't support or ever
>>>>> intent to support. *But* the jedec standard says the controller
>>>>> shall tristate their output during dummy cycles, so they are not
>>>>> just wait states but also a turnaround time for bidirectional signal
>>>>> lines (so you don't have two drivers on one signal line). So if a
>>>>> controller will tristate it's output the (conflated) mode bits might
>>>>> sample as random values. Thus I think we must not conflate the mode
>>>>> cycles and the dummy cycles. During mode cycles the controller has
>>>>> to drive a known value on the bus; that is also what the standard
>>>>> says. If you prepare such a large series, I think it makes sense to
>>>>> then have both a ncycles for dummy and ncycles for the mode. For
>>>>> both, buswidth and dtr should be ignored. If I read the standard
>>>>> correct, it assumes the mode bit width follows the bit width of the
>>>>> address phase.
>>>>
>>>> There are no users of those mode bits, so I didn't plan to describe use
>>>> them. But if we ever have such a need, the conversion will be much
>>>> easier than today. I am also not aware of any mode bits in SPI NAND at
>>>> this stage.
>>>
>>> Even if there are no users of the mode bits, they actively has to be
>>> driven as either 0 or 1. While during the dummy cycles the IO lines
>>> has to be tristate. Yes, we probably don't do this today either -
>>> maybe some controllers do some magic - but that doesn't mean it is
>>> correct. Thus we need do distinguish between the dummy cycles and
>>> the mode cycles.
>>
>> Yes, but maybe not now? I honestly don't think controllers today make
>> any use of it, because it is too easy to just turn the lines tristate
>> sometimes during the dummy phase. If we ever need this, we can add a
>> spi-mem capability 'mode-bits' and add a second field 'nmodes' next to
>> 'ncycles' in the dummy structure and fill those fields based on SPI NOR
>> SFDP data.
>>
>> But at this stage I would like to spare myself the need to think about
>> those other possible use cases. It's already quite complex to stop using
>> bytes, bus width and DTR information everywhere without breaking all
>> those controller drivers. Let's not extend this 70-patch series with a
>> feature nobody uses today?
>
> If I look at the NXP fspi driver (just because I know that driver),
> I see that it's actually wrong and it uses the dummy bits for
> everything. Honestly, not surprising as there are no mode cycles
> available. I don't expect you to fix all the drivers, but at least
> lay the ground work so that drivers can be fixed. I.e. split the
> dummy cycles into dummy cycles and mode cycles. The spi-nor already
> reads that from SFDP.

Can you show me how to use those mode bits in the fspi driver? If you
can give me a diff that can be applied and writes nmodes and ndummy cycles
to the correct fields, I'll have a look. Don't bother about the external
details, just assume you get those two u8 variables as part of the
op->dummy structure, show me how you would use them.

