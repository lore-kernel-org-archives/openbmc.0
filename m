Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D636606A32D
	for <openbmc@archiver.kernel.org>; Fri, 18 Dec 2026 10:10:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=zOM7xuP/
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jrNh84sgBz3bWX;
	Fri, 18 Dec 2026 21:10:32 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797588632;
	cv=none; b=GobXRgz22RCUdgrf/C30r5fKSekDJjriNgWek13365+V3KyvvIoFR+z6pbONxNiecBkNF9U4AQ2Rw8F9+RQ0njTJaBs5fnZMJhnwcZjNfwNw2HRC5kyPMyHgAw08dzOAKPH4WFcIGU2mcV6LkUDWm+8L+jtSdFAQMTSJsT9uGt6hIr6IvU7sFAl1hr0te35uHe66MOm73a0DsBXYgoIzABqfjW/tIufkIBS8cMZWBgwnLK7nWwVl6/mIcHyww98mEjtZhkay+MEAzsRSYQYEA6+7wv9PE5eLXd1NQN+sr5AEd749vZzIb/rcuUaMAZXwzq3H6GrkWDQf8CCEjUqaPQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797588632; c=relaxed/relaxed;
	bh=IX2IVU5cAyc5UR+kd4D9W0s60PbI5+RVTVLiypLOkJg=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 MIME-Version:Content-Type; b=RPUKadVlR1CFrMF6ie68YOmU4d4AYDIsUKw9czzv/HjiTgeL6iaQ14ta85hv0JuYNKt761CLr73BFo1GJwjrSBt6p4JMHwShMWesR2XJFSOMsK9mbnHv9JUBnKTKqanlGYQi9ISDrvZ/txL8wuAV0UYs3BiDgpbaqEtzbtecHjhPL6Jo6P9JZ3YGnersq8u3eHY8ydfuFdwxuNzFdD/0pPvm2+2mC1yEAm5fGo70qZKgfvX0ClWL/byJ7Z5B2ojZqX4Lp5NmsInfBZD0jSdyiNmmUjiAgZ+P4j5Owkib8qSB1IUy/tjEmihp3q5sMaV85iKLIS6Sxzb7A7DOj5vNYA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com; dkim=pass (2048-bit key; unprotected) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=zOM7xuP/; dkim-atps=neutral; spf=pass (client-ip=185.246.85.4; helo=smtpout-03.galae.net; envelope-from=miquel.raynal@bootlin.com; receiver=lists.ozlabs.org) smtp.mailfrom=bootlin.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=zOM7xuP/;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=bootlin.com (client-ip=185.246.85.4; helo=smtpout-03.galae.net; envelope-from=miquel.raynal@bootlin.com; receiver=lists.ozlabs.org)
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jrNh66s06z3bTf
	for <openbmc@lists.ozlabs.org>; Fri, 18 Dec 2026 21:10:30 +1100 (AEDT)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id A9C5F4E41A14;
	Fri, 18 Dec 2026 10:10:26 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 76D266054E;
	Fri, 18 Dec 2026 10:10:26 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 87D9F103C1D10;
	Fri, 18 Dec 2026 11:10:07 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797588624; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=IX2IVU5cAyc5UR+kd4D9W0s60PbI5+RVTVLiypLOkJg=;
	b=zOM7xuP/RlIKIgI6guCrE2HV7zawueUrSbp0r1OaEtPSASEhkv/+1oYMR5hpkBdwE9BC6R
	RdVvszd7qOCx6WsdcTzmcFFHAlHhurV/V74xmNoC8KXaMWVoiOrzPUOHJfA6k6kGRU58oE
	ibOSrqqrBnxBXMA2YYxRg+TeZzIAVH0JOTdGIZueCxhsmsc11A2zEGgPP6ZwmJ0xiBYf/S
	1D6htqiOkDrEj0OnNt2nXoViPCpW3YbBH0yJlg/oQVi6qv9SykwsbTyaMBmxBECJ0kDfOI
	Y+e8k+SJb8AL9LHAg73gju8MYU7glIx7cMrurtr2Ltps4OwIT9eLQDW1TOruvA==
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
In-Reply-To: <DNNRP55XDJQT.WUB3Z2UN2OVW@kernel.org> (Michael Walle's message
	of "Fri, 18 Dec 2026 10:56:53 +0100")
References: <20261127-macronix-upstreaming-spi-mem-cycles-v2-0-5c93f5e5d630@bootlin.com>
	<DNNQUB3190DU.YL4SFPAJ2L4Z@kernel.org> <87qzffaqit.fsf@bootlin.com>
	<DNNRP55XDJQT.WUB3Z2UN2OVW@kernel.org>
User-Agent: mu4e 1.12.12; emacs 30.2
Date: Fri, 18 Dec 2026 11:10:06 +0100
Message-ID: <87ld5mc329.fsf@bootlin.com>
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

On 18/12/2026 at 10:56:53 +01, "Michael Walle" <mwalle@kernel.org> wrote:

> On Fri Dec 18, 2026 at 10:26 AM CET, Miquel Raynal wrote:
>>> That being said, there is another angle to this: mode bits. At the
>>> moment, spi-nor just conflate both phases into the dummy phase,
>>> assuming they are only used for xip, which we don't support or ever
>>> intent to support. *But* the jedec standard says the controller
>>> shall tristate their output during dummy cycles, so they are not
>>> just wait states but also a turnaround time for bidirectional signal
>>> lines (so you don't have two drivers on one signal line). So if a
>>> controller will tristate it's output the (conflated) mode bits might
>>> sample as random values. Thus I think we must not conflate the mode
>>> cycles and the dummy cycles. During mode cycles the controller has
>>> to drive a known value on the bus; that is also what the standard
>>> says. If you prepare such a large series, I think it makes sense to
>>> then have both a ncycles for dummy and ncycles for the mode. For
>>> both, buswidth and dtr should be ignored. If I read the standard
>>> correct, it assumes the mode bit width follows the bit width of the
>>> address phase.
>>
>> There are no users of those mode bits, so I didn't plan to describe use
>> them. But if we ever have such a need, the conversion will be much
>> easier than today. I am also not aware of any mode bits in SPI NAND at
>> this stage.
>
> Even if there are no users of the mode bits, they actively has to be
> driven as either 0 or 1. While during the dummy cycles the IO lines
> has to be tristate. Yes, we probably don't do this today either -
> maybe some controllers do some magic - but that doesn't mean it is
> correct. Thus we need do distinguish between the dummy cycles and
> the mode cycles.

Yes, but maybe not now? I honestly don't think controllers today make
any use of it, because it is too easy to just turn the lines tristate
sometimes during the dummy phase. If we ever need this, we can add a
spi-mem capability 'mode-bits' and add a second field 'nmodes' next to
'ncycles' in the dummy structure and fill those fields based on SPI NOR
SFDP data.

But at this stage I would like to spare myself the need to think about
those other possible use cases. It's already quite complex to stop using
bytes, bus width and DTR information everywhere without breaking all
those controller drivers. Let's not extend this 70-patch series with a
feature nobody uses today?

Thanks,
Miqu=C3=A8l

