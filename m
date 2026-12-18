Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0468606A681
	for <openbmc@archiver.kernel.org>; Fri, 18 Dec 2026 09:26:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=g35JONmm
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jrMjf3C1hz3bZs;
	Fri, 18 Dec 2026 20:26:46 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797586006;
	cv=none; b=h4SQIc1T2tWKDZw62+y/l8OdzDR3DLreLnGA+0faHMqHw1egPOI9ypRzt1bWEFDwFvyY81Frq/39fXlSiyTHiVXplEGiTCSf2rJ6m6Ivm9+iwZTJjSVU6HKX159Z60hgPr7RyTJ54KNm0GnBRbTMn5JNMDDfSLGaJhJG3Aff1tiroxYAgm6hwBtmSza4hYsFJIpwyNhMer1lG1gCCvLZLnoe0PfSuFuquRiT5L746MeIkKeD7ipeB71nVCEADy+EHPKLWC8KvbSG2b7BrtK5QQUD/UwRfOBLeP0/dHmiLzybCUD1juakpzd6TeOfEtRnUJba7hHp5NVOTgNQ4Ca+7A==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797586006; c=relaxed/relaxed;
	bh=JR9lRlol3RJvZschoMKK9n9MGkh5EaCjG9UuSS+K20I=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 MIME-Version:Content-Type; b=oTxdgQMsx/5ojlBtbZV4YI31y9dct+dzENwhrCaFijz3T7cwf3Ljt1Mz6gJzRuneValqNd6/AOVOTiIWbRS7pJUy2paVYiosymv8kCQ42zmxrbQTte2v/nLsPYs1r5C0v4tdZOsdKBezqQJFM55hnpSy9STNVwQnYWx6x3MfkZueywUq9off8VJ7vnXhxpqW/e1jyV9r3I04TosaEQ54JFtIigBBNMFuB9Cgxl7u+xnX6iZ6AiTmWxWZ3P+CGblVjahr69LdDWrDxzcsn8U72lxEuPqGorcWIjIQwMIJYML0xocabbavu/6T4xSO6/M94E+MQdDEI6kGNTcUnOBrKQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com; dkim=pass (2048-bit key; unprotected) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=g35JONmm; dkim-atps=neutral; spf=pass (client-ip=185.171.202.116; helo=smtpout-04.galae.net; envelope-from=miquel.raynal@bootlin.com; receiver=lists.ozlabs.org) smtp.mailfrom=bootlin.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=g35JONmm;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=bootlin.com (client-ip=185.171.202.116; helo=smtpout-04.galae.net; envelope-from=miquel.raynal@bootlin.com; receiver=lists.ozlabs.org)
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jrMjc6YjBz3bWn
	for <openbmc@lists.ozlabs.org>; Fri, 18 Dec 2026 20:26:43 +1100 (AEDT)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 48B2DC072B7;
	Fri, 18 Dec 2026 09:26:56 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 51B2D6054E;
	Fri, 18 Dec 2026 09:26:38 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id D761B103C11C5;
	Fri, 18 Dec 2026 10:26:19 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797585995; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=JR9lRlol3RJvZschoMKK9n9MGkh5EaCjG9UuSS+K20I=;
	b=g35JONmmLGyVRNFG7gzcyzeNyJ3+VaCfSEXxk7YnlXM6krIUh3Fo0XvohKqS0lH05smTbM
	GBzzLITEpQSqiKMZC7BO85w+6qt2GVlHRD4mYitJBJCEIAozjS/XWlaPxmW4PzGszB6n0X
	mzLY/qBHzNLBbp7JRP3cAog29GnmVjNNCe8EK3xUWyGgUXC88rVvpu0Tw/o3nh4qLflYo0
	e6u2qCfi1Fg4W1HftdKHA7Cg42t1qBfz/omxYMrUbC9ieQDVh2KUbRlkbaTCTs7XGfCk/s
	pEheyKnckxIOjEqH/yQFqhWRvuDEWlkZ581/wBcKcyv1MfnC05AQcKxjaaviIA==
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
In-Reply-To: <DNNQUB3190DU.YL4SFPAJ2L4Z@kernel.org> (Michael Walle's message
	of "Fri, 18 Dec 2026 10:16:36 +0100")
References: <20261127-macronix-upstreaming-spi-mem-cycles-v2-0-5c93f5e5d630@bootlin.com>
	<DNNQUB3190DU.YL4SFPAJ2L4Z@kernel.org>
User-Agent: mu4e 1.12.12; emacs 30.2
Date: Fri, 18 Dec 2026 10:26:18 +0100
Message-ID: <87qzffaqit.fsf@bootlin.com>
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

Hi Michael,

On 18/12/2026 at 10:16:36 +01, "Michael Walle" <mwalle@kernel.org> wrote:

> On Fri Nov 27, 2026 at 3:22 PM CET, Miquel Raynal wrote:
>> SPI NOR SFDP data gives dummy cycles. SPI NAND devices express the dummy
>> phase using cycles as well. Those numbers are converted to bytes, then
>> passed to the spi and spi-mem controller drivers. A non-negligible
>> amount of those controller drivers convert bytes into cycles before
>> programming the registers.
>>
>> When the conversions are lossless, it is not a big deal, just time
>> spent. However these silent conversions sometimes hide bugs and
>> sometimes also prevent using certain chips/configurations, as recently
>> reported on Macronix 1-1-8 chips requiring 20 cycles. Not all
>> controllers can do that, but the ones that can, would anyway reject
>> those chips.
>
> Did you read the past discussion [1] about this? I'd like to re-ask
> the question if we need the dummy bus width and dtr properties at
> all. I'm still convinced you only need the number of (full!) clock
> cycles between the address and data phase. The standard says that
> the controller shall tristate it's outputs during these cycles. If
> I'm understanding your last reply here correct, you're about to go
> into that direction, right?

Yes that's exactly what I'm doing. Getting rid of dummy.nbytes,
dummy.buswidth and dummy.dtr. They will all be replaced by
dummy.ncycles. And that's why it's becoming such a big series: all
controller drivers are impacted. But I must say, I truly like the way it
looks, because it removes a lot of useless churns in most drivers.

> That being said, there is another angle to this: mode bits. At the
> moment, spi-nor just conflate both phases into the dummy phase,
> assuming they are only used for xip, which we don't support or ever
> intent to support. *But* the jedec standard says the controller
> shall tristate their output during dummy cycles, so they are not
> just wait states but also a turnaround time for bidirectional signal
> lines (so you don't have two drivers on one signal line). So if a
> controller will tristate it's output the (conflated) mode bits might
> sample as random values. Thus I think we must not conflate the mode
> cycles and the dummy cycles. During mode cycles the controller has
> to drive a known value on the bus; that is also what the standard
> says. If you prepare such a large series, I think it makes sense to
> then have both a ncycles for dummy and ncycles for the mode. For
> both, buswidth and dtr should be ignored. If I read the standard
> correct, it assumes the mode bit width follows the bit width of the
> address phase.

There are no users of those mode bits, so I didn't plan to describe use
them. But if we ever have such a need, the conversion will be much
easier than today. I am also not aware of any mode bits in SPI NAND at
this stage.

Cheers,
Miqu=C3=A8l

