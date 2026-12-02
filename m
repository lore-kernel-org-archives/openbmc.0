Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB510606A31A
	for <openbmc@archiver.kernel.org>; Wed,  2 Dec 2026 11:54:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=1EGg0uI7
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jfblm3HCYz2xSN;
	Wed, 02 Dec 2026 22:54:44 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796212484;
	cv=none; b=CarQCM9lC6+aiY7TdEKYPSZVRQ3n9owWIWGAKriOnUAy1PzAqTCO/7v0lBEX104/yInDpIxqox61zDUGbjBsvkjkk/yWeF7XZ0/OxScsNVWfMzYwkx8x4RZJFWHintw8YL8gTyu8RRBJHNQMk2QypLatG9VDOhwetQFbUk/LAnQGBbarrnWP2PYXXKwYt8NcHaTGiQEmR8fw45/9u2R4eGFha4hogsxvdn0+wKcHwSxpXoC+1VwsquFGrEVRbqJxO4coaxshDpqvrf7q+BQ32gh8opCvjf7kaFDAaDT3uowO+Uex9xHZCRsMOJ0kauGEJpCeClcnzP02kPkbvBz42Q==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796212484; c=relaxed/relaxed;
	bh=aJAATmRqAEyZC5JjGORjzIlMfd297oGDtM8IdC5AIHc=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 MIME-Version:Content-Type; b=AieoM4hwmuWk+HjvigUgoNkda36uJ1pq8lbV5vZyk32bznkeeXrqsKPwLWIbPLHyC1STjX/4VuCgD263vkskckhrzxroXS7woIa0X5RdxHWuBrpUEdckyyzYFrZdkuKDzF1UTApz1Sf9xvftAC6kwsrY+9q9NV57FarLjCpfhOteMflV0FFFOvAkkvGjJ2n0MRJokQSRrFwS/qSxrddACRfji+UE5DvDI+itW2VJiQJnkcKJItvCVNIxPSDvPzrKcz+AALM25Fky3Mc8+BCgehNAD9cXNoxVVTRKo3hUbVdnbUrxUOwc2bip4/WKBGJKpW/rrFNTIde6EFMCiw2meQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com; dkim=pass (2048-bit key; unprotected) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=1EGg0uI7; dkim-atps=neutral; spf=pass (client-ip=185.246.84.56; helo=smtpout-02.galae.net; envelope-from=miquel.raynal@bootlin.com; receiver=lists.ozlabs.org) smtp.mailfrom=bootlin.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=1EGg0uI7;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=bootlin.com (client-ip=185.246.84.56; helo=smtpout-02.galae.net; envelope-from=miquel.raynal@bootlin.com; receiver=lists.ozlabs.org)
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jfblk6xrTz2xPb
	for <openbmc@lists.ozlabs.org>; Wed, 02 Dec 2026 22:54:41 +1100 (AEDT)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 31D6B1A18D4;
	Wed,  2 Dec 2026 11:54:36 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id F10D56075F;
	Wed,  2 Dec 2026 11:54:35 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 6807311EA1797;
	Wed, 02 Dec 2026 12:54:11 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796212469; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=aJAATmRqAEyZC5JjGORjzIlMfd297oGDtM8IdC5AIHc=;
	b=1EGg0uI7bGYnpgYIMFYCN2Ik+wsHkCuMRboGfmAcMtmThBlKPoQhdnzwz4ThZVj7ARZshP
	JcRNkXA29RGBJUvuygLp4TP8AlB0Tc1PMNcEEp/shA/LTrtk0tqmV4+mVtEd6Od7r/zFyY
	lE9N7sfswBqBO0FmHOl3DZv7/y5wMcWyK5mkL8+pNZHYYnnSV9bLxucCxne84ijND20Y2z
	iBTJC0Su4chistChIhxuokJo/JGpR6wTAnfiJeamUWtZAzbQPYshgH02rvQTtleMQh1NWy
	NZgdYCvjVY4CWhWuZnfH4HgySSq4eb92vyy1BY/1uvx06IKFOKLU1yTPeK6J4Q==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: Bough Chen <haibo.chen@oss.nxp.com>
Cc: Mark Brown <broonie@kernel.org>,  Liang Yang <liang.yang@amlogic.com>,
  Feng Chen <feng.chen@amlogic.com>,  Xianwei Zhao
 <xianwei.zhao@amlogic.com>,  Han Xu <han.xu@nxp.com>,  Conor Dooley
 <conor.dooley@microchip.com>,  Valentina Fernandez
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
Subject: Re: [PATCH RFC v2 15/35] spi: fsl-qspi: Consume dummy cycles directly
In-Reply-To: <20261130112408.koedt4v4jkh5gyh2@shlinux89> (Bough Chen's message
	of "Mon, 30 Nov 2026 19:24:08 +0800")
References: <20261127-macronix-upstreaming-spi-mem-cycles-v2-0-5c93f5e5d630@bootlin.com>
	<20261127-macronix-upstreaming-spi-mem-cycles-v2-15-5c93f5e5d630@bootlin.com>
	<20261130112408.koedt4v4jkh5gyh2@shlinux89>
User-Agent: mu4e 1.12.12; emacs 30.2
Date: Wed, 02 Dec 2026 12:54:10 +0100
Message-ID: <87v75bnbj1.fsf@bootlin.com>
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
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 30/11/2026 at 19:24:08 +08, Bough Chen <haibo.chen@oss.nxp.com> wrote:

> On Fri, Nov 27, 2026 at 03:22:37PM +0100, Miquel Raynal wrote:
>> The controller programs the dummy phase in clock cycles, but the driver
>> converts the legacy dummy byte count into cycles. Advertise the
>> dummy_cycles capability and use op->dummy.ncycles directly.
>>=20
>> Signed-off-by: Miquel Raynal <miquel.raynal@bootlin.com>
>
> Test on imx6ull-14x14 evk board with one 4 bit spi-nor with the following=
 params:
> So:=20
> Reviewed-and-Tested-by: Haibo Chen <haibo.chen@nxp.com>

Nice! Thank you very much for testing (and reviewing)!

I'm not sure this double tag exists. I will instead pick-up:
Reviewed-by: Haibo Chen <haibo.chen@nxp.com>
Tested-by: Haibo Chen <haibo.chen@nxp.com>

Thanks,
Miqu=C3=A8l

