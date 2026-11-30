Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE56A606A329
	for <openbmc@archiver.kernel.org>; Mon, 30 Nov 2026 00:26:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IQASPm7U
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jd4Yv2Q9Tz2yDs;
	Mon, 30 Nov 2026 11:25:55 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1795998355;
	cv=none; b=WP6Quu7xUIgoWB2BovPD1xwo+eGmYHrjw/y98aTJIYwHdPCJoUVcFz4EMaOGkB8zK0RPc2UCF8FrDnTNR/4rhuW46eKKCCy2eNyKZQA77KLTD7NNeBKhDpH1asZ7IFfUk9vFrvo0su1rDnOVL20QXT8pYC154PgZoshMfmuEcNhaJkmrg22NfIpjKSAmPXFqgzDSPqz+h7iQB0W97q+PzvNcmY3HBPgQiLvAuXJZp4XG0RJePcIX5gf3xwzFWJMMXjx3nFRtrGKLRG8X1J0NoRF0nLwrz8DPGSBBknSzEKOr0qdBU+zTdW8Y+GIIxckrMqHXVS8V/TjxoV3emuuqfw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1795998355; c=relaxed/relaxed;
	bh=JEXrh9i9wspnESxWO7FBtapSviXWA3K0n1kTgB7m7uI=;
	h=MIME-Version:References:In-Reply-To:From:Date:Message-ID:Subject:
	 To:Cc:Content-Type; b=OhQpV6yt/TyvIiXQgOK0PJWzQkuv8ZeQlmmiFQETpNQKbwbpOW6N/pJXxjkqFo3nex4KyrijiylvvcfaZyFNuad4wBGY89e34O/LSqOymy42AugTjrAaOqo3i2doOQxTAhMPS2ez2hCMCH06ThbqPRplYTjWf/M6OeueDoNnpbB26sQ8xAH/S2tzt1LsXG23XlWaHpnt+LAZIqDkdewjdw/z+Cl2d/DA4b5SkieKfv6ydOdRVugNXIo7CNsaa9P7L9GQnHXOoW3lja7J4YW83/hcTQlVsqygYwIlHdw4Mhc1cJ0jt3r5n6/soMPZs2fx/bsMjrGWsggV0zkOtTTPcA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IQASPm7U; dkim-atps=neutral; spf=pass (client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org; envelope-from=linusw@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IQASPm7U;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org; envelope-from=linusw@kernel.org; receiver=lists.ozlabs.org)
Received: from sea.source.kernel.org (sea.source.kernel.org [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jd4Yt2Nmdz2xRv
	for <openbmc@lists.ozlabs.org>; Mon, 30 Nov 2026 11:25:54 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 84CB244845
	for <openbmc@lists.ozlabs.org>; Mon, 30 Nov 2026 00:25:51 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5568D1F00926
	for <openbmc@lists.ozlabs.org>; Mon, 30 Nov 2026 00:25:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795998351;
	bh=JEXrh9i9wspnESxWO7FBtapSviXWA3K0n1kTgB7m7uI=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=IQASPm7UkJhgY+CRmsEUBiNsMH6ugvTFYOLT8uX2U1kQljjMbxpzQzVOX9DPBVR79
	 MK0OFyXYC6Bs4Q1cTbB/AQGwdCobiJQpTFYlyO2mIzV7aZUxSjOtZawWLcwyEd5xBk
	 LFeawWPeHEaihxGbYDoFrseb8cCLkv2yYP+eFKexehHw9kKvqheIvVjzYlFnaOQGtR
	 zH9rFsE9AujuzzS2pK7Xy/P+NdSQ5hm4axjLUxFI3ygqPLGY+CLDYUj75uDsWHuXBd
	 p4x7ncMuFkl+NYrfu1SkiI3Zbh5riyWY8xkEhrsbp3DS39J+/qn01siB76RiorjmuE
	 KCZ/++J5KPjvA==
Received: by mail-lf1-f41.google.com with SMTP id 2adb3069b0e04-5be3ed646a5so4398074e87.1
        for <openbmc@lists.ozlabs.org>; Sun, 29 Nov 2026 16:25:51 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFC6F6J6HD3uDZ19DBLRrqJLtCT5ToQfSYievUXmPTjzsY3CcuKyG/PSVfPNoFH1yL+4edS9/k8@lists.ozlabs.org
X-Gm-Message-State: APuU4Z+QUiSFlSOL05F7AzFeWWuYO1r9A//jb9SmU0zBEqVxM74rVDqx
	RO17Ds/1q5Cy4DTkISs5D+Mxiu0LflLan1CWGFQZkNijBzxmQEj/GFBOtI4m2Vex5sdBZJarn2V
	Bxesb/10g3kFLc/3N+xmLkSlzv/mYHKI=
X-Received: by 2002:ac2:4f0e:0:b0:5c3:282d:4ee9 with SMTP id
 2adb3069b0e04-5c3282d4f55mr5429579e87.48.1795998349836; Sun, 29 Nov 2026
 16:25:49 -0800 (PST)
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
References: <20261114-irqchip-cleanup-api-v1-1-4a9d598b0bdb@nxp.com>
In-Reply-To: <20261114-irqchip-cleanup-api-v1-1-4a9d598b0bdb@nxp.com>
From: Linus Walleij <linusw@kernel.org>
Date: Mon, 30 Nov 2026 01:25:36 +0100
X-Gmail-Original-Message-ID: <CAD++jLmT-D8gbeJM+w+s6=MYuYnHN1pF7t0Osbwn4nxM_Y1CBQ@mail.gmail.com>
X-Gm-Features: Aa3M54ozV4kMo1J7VtYrlzDggA1CUr1VdoqjrnoVzCJUDm0WakBPQGzWS0HfFNw
Message-ID: <CAD++jLmT-D8gbeJM+w+s6=MYuYnHN1pF7t0Osbwn4nxM_Y1CBQ@mail.gmail.com>
Subject: Re: [PATCH] irqchip: Convert chained handlers to guard_chained_irq()
To: Peng Fan <peng.fan@linux.dev>
Cc: Thomas Gleixner <tglx@kernel.org>, Radu Rendec <radu@rendec.net>, 
	Krzysztof Kozlowski <krzk@kernel.org>, Peter Griffin <peter.griffin@linaro.org>, 
	Alim Akhtar <alim.akhtar@samsung.com>, Andrew Lunn <andrew@lunn.ch>, 
	Gregory Clement <gregory.clement@bootlin.com>, 
	Sebastian Hesselbarth <sebastian.hesselbarth@gmail.com>, Ryan Chen <ryan_chen@aspeedtech.com>, 
	Benjamin Herrenschmidt <benh@kernel.crashing.org>, Joel Stanley <joel@jms.id.au>, 
	Andrew Jeffery <andrew@codeconstruct.com.au>, Billy Tsai <billy_tsai@aspeedtech.com>, 
	Tan Siewert <tan.siewert@9elements.com>, Eddie James <eajames@linux.ibm.com>, 
	Florian Fainelli <florian.fainelli@broadcom.com>, Ray Jui <rjui@broadcom.com>, 
	Scott Branden <sbranden@broadcom.com>, 
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, Caleb James DeLisle <cjd@cjdns.fr>, 
	Marc Zyngier <maz@kernel.org>, Miodrag Dinic <miodrag.dinic@mips.com>, Frank Li <Frank.Li@nxp.com>, 
	Sascha Hauer <s.hauer@pengutronix.de>, Pengutronix Kernel Team <kernel@pengutronix.de>, 
	Fabio Estevam <festevam@gmail.com>, Herve Codina <herve.codina@bootlin.com>, 
	Huacai Chen <chenhuacai@kernel.org>, WANG Xuerui <kernel@xen0n.name>, 
	Jiaxun Yang <jiaxun.yang@flygoat.com>, Vladimir Zapolskiy <vz@mleia.com>, 
	Piotr Wojtaszczyk <piotr.wojtaszczyk@timesys.com>, Anup Patel <anup@brainfault.org>, 
	Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
	Alexandre Ghiti <alex@ghiti.fr>, Samuel Holland <samuel.holland@sifive.com>, 
	Qin Jian <qinjian@cqplus1.com>, Changhuang Liang <changhuang.liang@starfivetech.com>, 
	Maxime Coquelin <mcoquelin.stm32@gmail.com>, Alexandre Torgue <alexandre.torgue@foss.st.com>, 
	Chen-Yu Tsai <wens@kernel.org>, Jernej Skrabec <jernej.skrabec@gmail.com>, Nishanth Menon <nm@ti.com>, 
	Tero Kristo <kristo@kernel.org>, Santosh Shilimkar <ssantosh@kernel.org>, 
	Michal Simek <michal.simek@amd.com>, Anirudha Sarangi <anirudha.sarangi@amd.com>, 
	Tushar Nimkar <tushar.nimkar@amd.com>, linux-kernel@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-samsung-soc@vger.kernel.org, 
	linux-i2c@vger.kernel.org, openbmc@lists.ozlabs.org, 
	linux-aspeed@lists.ozlabs.org, linux-rpi-kernel@lists.infradead.org, 
	linux-mips@vger.kernel.org, imx@lists.linux.dev, loongarch@lists.linux.dev, 
	linux-riscv@lists.infradead.org, linux-stm32@st-md-mailman.stormreply.com, 
	linux-sunxi@lists.linux.dev, git@amd.com, linux-arm-msm@vger.kernel.org, 
	Peng Fan <peng.fan@nxp.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, Nov 14, 2026 at 4:06=E2=80=AFPM Peng Fan <peng.fan@linux.dev> wrote=
:

> From: Peng Fan <peng.fan@nxp.com>
>
> Use the scope-based guard_chained_irq() helper in all chained handlers
> under drivers/irqchip/ so that chained_irq_exit() is always invoked when
> the handler returns. Handlers that duplicated the exit call on an error
> path or jumped to a common exit label simply return now and rely on the
> guard.
>
> No functional changes.
>
> Signed-off-by: Peng Fan <peng.fan@nxp.com>

Nice.
Reviewed-by: Linus Walleij <linusw@kernel.org>

Yours,
Linus Walleij

