Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A652E606A32F
	for <openbmc@archiver.kernel.org>; Sun, 20 Dec 2026 00:21:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=McT4D+gj
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jsMWb5lJTz3bTj;
	Sun, 20 Dec 2026 11:21:31 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=172.105.4.254
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797587821;
	cv=none; b=Ypj+GVrrEnaRNuRqGck9CAEW6JMQ+0NfpY7L5KAPfDbVym13o8SuTqX+A1UqqjOuGhqCD/rrusNWVEBakePEvo0Yh49GCQf3zwOjElJiIJRwjNTqpctjoPD6YGktLTpSZqqN6+rRlzAfsQD1StoCcxCzpxYvw6LzCaT/Qw6Q9BYbmlC/TqEoIRWa4BKfpq3dLETS5lpNIS7HTo+yxGEZX137zjQWbBDhRMVn0vcB/m5IStZgEO5C1VkenXLemdpZwtxkmLvK1+SJbI/iX+EeQhXGk3KC+PqJwwhhVHqFtutKaKRY+LGFYKnyZKnP8hi2GktrG82Yzkcmq0dUCjL0Rw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797587821; c=relaxed/relaxed;
	bh=BYDRRN2i5TzuXlWUohpN7RCGIS/LWXdNXT9pvrQVfpE=;
	h=Mime-Version:Content-Type:Date:Message-Id:To:Subject:Cc:From:
	 References:In-Reply-To; b=VJ5JjDnwWKSD5K/+4AddtLSleNqT2hFm37RoZTtMQvAvtGD1iTVHUeN+mK47F1XfzWYUciaP3rv4b1ceu5D16/pfKcU3NSkY106WL2RxR5t72dPUsx+c3q5UDzrFJtvIbpZH2GCyQhPQvRNnBAtKrvljtjdZbGq3VVAKaEogo0p9XWyLxXDwxbh0vl+Pvgoo0vjN12xSQvxe/r42eKoBxdoLOIf680ChytI+pgKXleEDSdtqKJTKHXOKxYQGdwAwhEzw1LV2cw9TVkcb8emBhXIECE7PoX74gQDXYvY58PoFkg3fMwESMMTRct3TfZUmLGsfWY7jWtbIl27XZobChw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=McT4D+gj; dkim-atps=neutral; spf=pass (client-ip=172.105.4.254; helo=tor.source.kernel.org; envelope-from=mwalle@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=McT4D+gj;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=172.105.4.254; helo=tor.source.kernel.org; envelope-from=mwalle@kernel.org; receiver=lists.ozlabs.org)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with UTF8SMTPS id 4jrNNX3Vcdz2xSN
	for <openbmc@lists.ozlabs.org>; Fri, 18 Dec 2026 20:57:00 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with UTF8SMTP id CD95362119;
	Fri, 18 Dec 2026 09:56:57 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id CF77C1F000DA;
	Fri, 18 Dec 2026 09:56:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797587817;
	bh=BYDRRN2i5TzuXlWUohpN7RCGIS/LWXdNXT9pvrQVfpE=;
	h=Date:To:Subject:Cc:From:References:In-Reply-To;
	b=McT4D+gjcfhEdshIM5HJPojZYNaNvkRuS5BnEcALenVWjwnbEewvhfQ76f7xlEL1Q
	 CJlc/WOC8DoVEkhBv/cOrvNkw2V5NsVEztTamWpUU3uFlESWehEq/zY8KXYfDGxg1p
	 PIfOuaDih4EKq5aS0XTrE4fYPv+nqfH9SJE0ApnXFR7efjS6ZPMVX33Ao+iMOlQI5N
	 1jftOU5eYu2r2pbszED49mMlvz0GUD5KFd1F961Y4skxaOmwAXXaxlOruv3MDjqf2e
	 xEgl8Ipwn7RozCjyuMjler1AADz9EEnyfHnqEgXZIdvJNEY6fbcq7ex0Fnu/2T4+9+
	 +uvEzJU/VLGgQ==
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
 boundary=a9850549ffd697296f1d9181ac7757404e4fa5e2986850288e96ca7989b5;
 micalg=pgp-sha384; protocol="application/pgp-signature"
Date: Fri, 18 Dec 2026 10:56:53 +0100
Message-Id: <DNNRP55XDJQT.WUB3Z2UN2OVW@kernel.org>
To: "Miquel Raynal" <miquel.raynal@bootlin.com>
Subject: Re: [PATCH RFC v2 00/35] spi: spi-mem: Express the dummy phase
 using cycles when relevant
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
X-Mailer: aerc 0.20.0
References: <20261127-macronix-upstreaming-spi-mem-cycles-v2-0-5c93f5e5d630@bootlin.com> <DNNQUB3190DU.YL4SFPAJ2L4Z@kernel.org> <87qzffaqit.fsf@bootlin.com>
In-Reply-To: <87qzffaqit.fsf@bootlin.com>
X-Spam-Status: No, score=-6.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--a9850549ffd697296f1d9181ac7757404e4fa5e2986850288e96ca7989b5
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8

On Fri Dec 18, 2026 at 10:26 AM CET, Miquel Raynal wrote:
>> That being said, there is another angle to this: mode bits. At the
>> moment, spi-nor just conflate both phases into the dummy phase,
>> assuming they are only used for xip, which we don't support or ever
>> intent to support. *But* the jedec standard says the controller
>> shall tristate their output during dummy cycles, so they are not
>> just wait states but also a turnaround time for bidirectional signal
>> lines (so you don't have two drivers on one signal line). So if a
>> controller will tristate it's output the (conflated) mode bits might
>> sample as random values. Thus I think we must not conflate the mode
>> cycles and the dummy cycles. During mode cycles the controller has
>> to drive a known value on the bus; that is also what the standard
>> says. If you prepare such a large series, I think it makes sense to
>> then have both a ncycles for dummy and ncycles for the mode. For
>> both, buswidth and dtr should be ignored. If I read the standard
>> correct, it assumes the mode bit width follows the bit width of the
>> address phase.
>
> There are no users of those mode bits, so I didn't plan to describe use
> them. But if we ever have such a need, the conversion will be much
> easier than today. I am also not aware of any mode bits in SPI NAND at
> this stage.

Even if there are no users of the mode bits, they actively has to be
driven as either 0 or 1. While during the dummy cycles the IO lines
has to be tristate. Yes, we probably don't do this today either -
maybe some controllers do some magic - but that doesn't mean it is
correct. Thus we need do distinguish between the dummy cycles and
the mode cycles.

-michael

--a9850549ffd697296f1d9181ac7757404e4fa5e2986850288e96ca7989b5
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iKgEABMJADAWIQTIVZIcOo5wfU/AngkSJzzuPgIf+AUCayUDZRIcbXdhbGxlQGtl
cm5lbC5vcmcACgkQEic87j4CH/hG/QGAnW59qjY/v2NnOUecD5pzr1sOKwe1cOsY
k584IUdFLMW3ud1MAJMeeLtyZHj7hpBoAX4gWQ+4uxEnIg/0kJrykKIL8P7OsJET
5oW3FEK2OJccRB/6dSgr0nyNmQqFv/7OIlU=
=rGMc
-----END PGP SIGNATURE-----

--a9850549ffd697296f1d9181ac7757404e4fa5e2986850288e96ca7989b5--

