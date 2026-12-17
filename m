Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79218606A31D
	for <openbmc@archiver.kernel.org>; Thu, 17 Dec 2026 18:23:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MU21k3Ir
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jqzfn5CNMz309w;
	Fri, 18 Dec 2026 05:22:57 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=172.234.252.31
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797531777;
	cv=none; b=bcinETW51QpAfg79pp3ZTO5yDzDTecO/McI68fKRWXYjQexDcx2uvjwq9tX5n54T/mBXA/vLsDizhzRRJFHp2c6bJgfQgwL3TG3IDL7KlWyWfzMflIs+X/a86uJP2rGUu19hRtb5ICDNhgQpdqnpD3VzVmZsE2eqhzZqjyeCn4vqTO8bMwzCpIUTnjxih+FsMjTS/BKp49EKte0LUwAdHcgkSEpA3kNVW6/R6qkRPgWsIc1mE/y1zkzouK0700NTiO9ZzABUHeoeaW68HoVeqNSkZswrDDGj3bs8mH0zVi8JJNHz2qmt8PTFExG0z+ZRrlB6YVP0uIUhQ7D3Ygy7Wg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797531777; c=relaxed/relaxed;
	bh=mBn7Ym5D+QvhR6lrJHdO0NNrZSp39OyIlv9cj151lDs=;
	h=Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To; b=NjJZ/kuflPdztLkwSEdDTLeExMkcEJjMAEMuD6MkupT7Ppxn6gjqP2/8aMjJyt8qypBpFTfyZei9qxoQGD87UZkPyLlV3S5B65mmLwE2RY8GRjGRmHkF9Fs8zdnlCT8IqF540c+ykxncDxlkYZEk/HqW3kmDUNv8S8U3nMiLlIpzmu6BXdc1ktgYtVZqern4uycvayzQ7GwDPeaxKRpBAxliRdXZI6vnGcbasrVq0Itjko+4WFhbXh6BwRD2qxr+Xm0vZxgAtRTeB/zspRIyojnRABJmg4s0VI7DQjBdDV7sHG5eJKgggJxAMJee9e6rrgcnvw09CIXb9M1T81/uWA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MU21k3Ir; dkim-atps=neutral; spf=pass (client-ip=172.234.252.31; helo=sea.source.kernel.org; envelope-from=broonie@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MU21k3Ir;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=172.234.252.31; helo=sea.source.kernel.org; envelope-from=broonie@kernel.org; receiver=lists.ozlabs.org)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jqzfm20KQz304x
	for <openbmc@lists.ozlabs.org>; Fri, 18 Dec 2026 05:22:56 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id B8976405D3;
	Thu, 17 Dec 2026 18:22:53 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 759F51F000D9;
	Thu, 17 Dec 2026 18:22:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797531773;
	bh=mBn7Ym5D+QvhR6lrJHdO0NNrZSp39OyIlv9cj151lDs=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=MU21k3Ir1aP7TnIphRPgXndtKSFhllVIhdMg31wZf+GLKatJFSEvVRB5IUYRuWM3O
	 eHyJmA/rRsp3pdevyHpr6tWEnkTDrAC42RdpWeUS7m79XbtnYJN0vuaj6dz6EqmgI1
	 nuNfRU5mxPxeSZ8YwUS6IUqPNOgb76Filu5qnIfwCaZr9Yv/6R58NeAO5cBw70fCbK
	 gl6TXyF7iwLhRdaiNvDjd73G9ue5PyGOdjqfsEBqGQWQ8SQHePSABVERKad8DwQ+rm
	 EwP+Ih5z50Y8ZAQqDUoamsbWsXRY0qdb99o/O4rvX3YYXpxVVA+nVMY7Il9V5Ibeiv
	 o1q813b6lMF4A==
Received: by traversing.sirena.org.uk (Postfix, from userid 1000)
	id 8283A38FC7EE; Thu, 17 Dec 2026 18:22:50 +0000 (GMT)
Date: Thu, 17 Dec 2026 18:22:50 +0000
From: Mark Brown <broonie@kernel.org>
To: Miquel Raynal <miquel.raynal@bootlin.com>
Cc: Liang Yang <liang.yang@amlogic.com>, Feng Chen <feng.chen@amlogic.com>,
	Xianwei Zhao <xianwei.zhao@amlogic.com>, Han Xu <han.xu@nxp.com>,
	Conor Dooley <conor.dooley@microchip.com>,
	Valentina Fernandez <valentina.fernandezalanis@microchip.com>,
	Daire McNamara <daire.mcnamara@microchip.com>,
	Haibo Chen <haibo.chen@nxp.com>, Jyan Chou <jyanchou@realtek.com>,
	Yu-Chun Lin <eleanor.lin@realtek.com>,
	Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	Alexandre Torgue <alexandre.torgue@foss.st.com>,
	Pratyush Yadav <pratyush@kernel.org>,
	Michael Walle <mwalle@kernel.org>,
	Takahiro Kuwano <takahiro.kuwano@infineon.com>,
	Richard Weinberger <richard@nod.at>,
	Vignesh Raghavendra <vigneshr@ti.com>,
	Tudor Ambarus <tudor.ambarus@linaro.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	Masami Hiramatsu <mhiramat@kernel.org>,
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	Nicolas Ferre <nicolas.ferre@microchip.com>,
	Alexandre Belloni <alexandre.belloni@bootlin.com>,
	Claudiu Beznea <claudiu.beznea@tuxon.dev>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Yogesh Gaur <yogeshgaur.83@gmail.com>,
	Chris Packham <chris.packham@alliedtelesis.co.nz>,
	Jonathan =?iso-8859-1?Q?Neusch=E4fer?= <j.neuschaefer@gmx.net>,
	Michal Simek <michal.simek@amd.com>,
	Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
	Alvin Zhou <alvinzhou@mxic.com.tw>,
	Cheng Ming Lin <chengminglin@mxic.com.tw>,
	linux-spi@vger.kernel.org, linux-kernel@vger.kernel.org,
	linux-amlogic@lists.infradead.org, imx@lists.linux.dev,
	linux-riscv@lists.infradead.org,
	linux-stm32@st-md-mailman.stormreply.com,
	linux-arm-kernel@lists.infradead.org, linux-mtd@lists.infradead.org,
	linux-trace-kernel@vger.kernel.org,
	linux-mediatek@lists.infradead.org, openbmc@lists.ozlabs.org
Subject: Re: [PATCH RFC v2 00/35] spi: spi-mem: Express the dummy phase using
 cycles when relevant
Message-ID: <2a1bbc4a-63f9-40cd-89dc-91ea4f07b25e@sirena.org.uk>
References: <20261127-macronix-upstreaming-spi-mem-cycles-v2-0-5c93f5e5d630@bootlin.com>
 <d95e931f-0521-42db-85ac-a4d1fc4018fd@sirena.org.uk>
 <878q1nddxf.fsf@bootlin.com>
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
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="khxZv6B6daAeNJ1a"
Content-Disposition: inline
In-Reply-To: <878q1nddxf.fsf@bootlin.com>
X-Cookie: Phasers locked on target, Captain.
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


--khxZv6B6daAeNJ1a
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On Thu, Dec 17, 2026 at 06:17:48PM +0100, Miquel Raynal wrote:

> > Please do not stack serieses on top of of each other like this,
> > especially not enormous ones like this.  It makes it far too difficult
> > to track what is going on.

> These were marked RFC, I didn't thought you would try to apply them, I
> instead wanted to show off what was going on since it is a pretty
> impacting series.

I track everything with b4 review which works with things in git, and
frankly so many people are sending things in various states which can't
be applied that I'm just getting incredibly frustrated with the whole
idea anyway independently of any given series.

--khxZv6B6daAeNJ1a
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQReagvpf3TrrA7BoYYv73Ows9A4iQUCayQodgAKCRAv73Ows9A4
iV1oAQDCroVCUwJ3KuGUNvco7OCrciWhZlmZ8nilmAa4+7pc8AEAuhlYoxwSrh4O
TrZenGiKrHQ1pDxJf8BJNzNyOJ6UwA0=
=PksW
-----END PGP SIGNATURE-----

--khxZv6B6daAeNJ1a--

