Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E20B2606A31A
	for <openbmc@archiver.kernel.org>; Tue, 22 Dec 2026 08:42:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=OqWvG+1B
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jtpX64QfBz3bTf;
	Tue, 22 Dec 2026 19:41:58 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797928918;
	cv=none; b=lOhSv3GTMBXk0WzHzxzlpbNmOyuEVzF9j4vrK0YzVAUDQd+C4+bpS2Tx3ahgan0OTRn5ofxJY5/uGBTNOYCOLT2MRZ55ayi1FXRWGkuAkAqwCc517ESMvWNFDHu+RVyYjBLXBsEidv2fIjmYL8KEdWPWlAtk9uRqloo/fWTJEEattg+tMzjhTvx4atDSo6bo4PpgNHjlK9XBz08YC2Q2Dj1mQURExUX0PBzB8Y36z/kpOM47O4SCBtppVIaZl11VNmxGcy1RMsfuBIGB6skbTzG/ZAHgZo2t8k+V4PXKqaztB+jemK1eHtJl20xLq77VZS3l3ldzYtPO8BexCtaHAw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797928918; c=relaxed/relaxed;
	bh=wB4YAJ6dYwDG8cZ8YXbsST0bdcEPXU16a0vUj+tMB6c=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 MIME-Version:Content-Type; b=hKT0atPNsCflXJ6FHO6Ca2vnRVmgc4wwOIu4zvVXS116PNHp+A6ZkLrDdVQ+KauaorGFaQqnHAiAoViO1FHsfonhiy/afxm+SVv60WkgWRQAwYiwyhtJSeyKmpeyqi6dWpgz9a7kVADXOIHQBF8xp4Qeqo8muDnJQ5IbCxeKIkVRF1c7m4PDSfHuDLugFVsgaPF73TCRGX/JUfEspwFwRSX7NHKLp0yRSlYcwe/jHkaJf1Rk8wBW9ohZMC1uUw2dJhGkLn60vTd7yU5L1o1mplxcRHzgWHoaN38VKKpXY9L2hOZporrbYEnIpJLPGF1lelhwEyuOVIgzQDpyJ6gqRA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com; dkim=pass (2048-bit key; unprotected) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=OqWvG+1B; dkim-atps=neutral; spf=pass (client-ip=185.171.202.116; helo=smtpout-04.galae.net; envelope-from=miquel.raynal@bootlin.com; receiver=lists.ozlabs.org) smtp.mailfrom=bootlin.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=OqWvG+1B;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=bootlin.com (client-ip=185.171.202.116; helo=smtpout-04.galae.net; envelope-from=miquel.raynal@bootlin.com; receiver=lists.ozlabs.org)
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jtpX4484Pz2yTK
	for <openbmc@lists.ozlabs.org>; Tue, 22 Dec 2026 19:41:54 +1100 (AEDT)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 33D1CC07282;
	Tue, 22 Dec 2026 08:41:44 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id A5C5F602E5;
	Tue, 22 Dec 2026 08:41:44 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 9D3BD103C1A6A;
	Tue, 22 Dec 2026 09:41:23 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797928901; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 in-reply-to:references; bh=wB4YAJ6dYwDG8cZ8YXbsST0bdcEPXU16a0vUj+tMB6c=;
	b=OqWvG+1B3IrehoVjj4vXhpz0VFImxyRyiStyGyhxsLOE/iUPe5Mo/zTe/JUfyB9R15Od4C
	sfaN9JFkQBsVBb8IO/egNf5/GKBeLvQtDUej73jotZFn8bSE4TpTUCLYp4m3dwouAtvzuB
	JvONYh6o1AqcRLmvyYnJgmjty0FIKhD/bbC9/GBVv2ZGdBvfkrDPYpH/f2/bj5XffSi1+0
	BNm6Yp9Jb0mt0akI5iSEiBUDLuUuDd8n7gQbgIxVT7wouKbhRzVJ2ARyUk8Ph65lYyk5dU
	iIyCI/HwNLrwy6CSrM3qlW/nlcl9sKn2ZguNWm0Ri2nuojWv9YLyoc3uwk0yBQ==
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
In-Reply-To: <7d87de3c-c3b6-4b31-8d58-d978104fd0d7@sirena.org.uk> (Mark
	Brown's message of "Mon, 21 Dec 2026 16:47:01 +0000")
References: <20261127-macronix-upstreaming-spi-mem-cycles-v2-0-5c93f5e5d630@bootlin.com>
	<d95e931f-0521-42db-85ac-a4d1fc4018fd@sirena.org.uk>
	<878q1nddxf.fsf@bootlin.com>
	<2a1bbc4a-63f9-40cd-89dc-91ea4f07b25e@sirena.org.uk>
	<878q1iaakj.fsf@bootlin.com>
	<7d87de3c-c3b6-4b31-8d58-d978104fd0d7@sirena.org.uk>
User-Agent: mu4e 1.12.12; emacs 30.2
Date: Tue, 22 Dec 2026 09:41:22 +0100
Message-ID: <87wlp1907h.fsf@bootlin.com>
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


>> So I guess I'll anyway try sending this massive 70-patch conversion
>> series (still working on it), you'll tell me if you want it to be
>> handled differently.
>
> Sure, that sounds good - base it off -rc1 when that is released or
> something.

Yes

