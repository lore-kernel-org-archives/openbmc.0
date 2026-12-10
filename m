Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88F96606A32F
	for <openbmc@archiver.kernel.org>; Thu, 10 Dec 2026 09:40:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=LY7IcNTC
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jlSP63lyqz2ygn;
	Thu, 10 Dec 2026 20:40:26 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796895626;
	cv=none; b=MxgeoAe7AB/vccrEj153LqFouKbfbZaiI+S/dAXA1aIENTze85emBk013IMN3B9NIZlqOBuATfJUK3QijAQbQN+MV4pz7O8uwm0R1TXiMjhc5MG5yVItPFOHBigYLnauVGNSORmtUF1QL/pBkz5YWJNTgeqRNjP489bGwYfx6WENbkOPHF1F0nPZiYSr3RFEU6twZEbpT2012uoOqiDuIEHjfzL/x1iHmTOLVFaJ6qY55HPktoukFn/Wfs9Y7FyYussMI2zbxrBsoVSHW4QIklksS8cwxnU7gJ4Uth4IFqfD/qT4HoTkhPpBjmJzmhDF9JLLCHjfxpKp6NYfPltw0A==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796895626; c=relaxed/relaxed;
	bh=aFCrw5rWVyguF5chJn5xts/0IDxPYSO7aLdeJyeDWiM=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 MIME-Version:Content-Type; b=E5VpoPt+CkgadGDCITxJ+UC9pQenQX8soy3QlWkO8lCg28I9GDhvRZYT4aZVeb1qrEy/1+SOJx3LFg6jhHnaRA3doumtfCvVfc5Nbng79Irqc2obiZPVk9ycbaMeVJ6UziNnmi6tisvPj0QB3576hnd6JD7C+0US79d51TcpVY3EjhO9xNASOzmlhXZvv/p3gh12v1nEuGwUYMFYwcETV3TL08u8GpLdnQgNRV+F182VJci3KrJJFMJFVhMhceap0PuGjnbA4qLg0apvVWmFNfPPOC4NJq8E3HtX098nv+nEh5Jm+yVBOEhKANy4DSEKd5Zpjb9Rsltztdt2kX9fwQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com; dkim=pass (2048-bit key; unprotected) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=LY7IcNTC; dkim-atps=neutral; spf=pass (client-ip=185.171.202.116; helo=smtpout-04.galae.net; envelope-from=miquel.raynal@bootlin.com; receiver=lists.ozlabs.org) smtp.mailfrom=bootlin.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=LY7IcNTC;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=bootlin.com (client-ip=185.171.202.116; helo=smtpout-04.galae.net; envelope-from=miquel.raynal@bootlin.com; receiver=lists.ozlabs.org)
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jlSP44zpvz2yXj
	for <openbmc@lists.ozlabs.org>; Thu, 10 Dec 2026 20:40:22 +1100 (AEDT)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 292DAC08CB7;
	Thu, 10 Dec 2026 09:40:32 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 8A7BE604ED;
	Thu, 10 Dec 2026 09:40:17 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id AEAE711ED161C;
	Thu, 10 Dec 2026 10:40:05 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796895616; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=aFCrw5rWVyguF5chJn5xts/0IDxPYSO7aLdeJyeDWiM=;
	b=LY7IcNTCor/rNWZevuxtkiWK/ruYyJLDGvEn/4qW+d9xznKifJe/XVEZHxGDC0kN36PTpZ
	wdVsU78QRVyOcCLWrcnysD7ZxF7ZY8GznaU3Vu5x+/mHvbpVDjPUQy4MIelVB+rR4XLC8j
	gvfyGbbtNVj4FJCHGohIn1IHgKcyf+Q28O1tkc1w0iQ3xW9fZLFAf4tAS3uaU29vl+85h2
	6OM9MKWSLGYFS7Yrsr5MsxRd6aORXLKXQy0syAzc//V14CmoF3Gm2OWO6Own4MiwJkv3jJ
	1My9IBVTH45sPJRh6X2+8Lw+SEQvzYfiPx6jpwTMYQZM1CCYfISZYAaHxMXa8w==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: Jacky Huang <ychuang570808@gmail.com>
Cc: Andrew Jeffery <andrew@codeconstruct.com.au>,  Jacky Huang
 <ychuang3@nuvoton.com>,  Shan-Chun Hung <schung@nuvoton.com>,  Avi Fishman
 <avifishman70@gmail.com>,  Tomer Maimon <tmaimon77@gmail.com>,  Tali Perry
 <tali.perry1@gmail.com>,  Patrick Venture <venture@google.com>,  Nancy
 Yuen <yuenn@google.com>,  Benjamin Fair <benjaminfair@google.com>,  Rob
 Herring <robh@kernel.org>,  Krzysztof Kozlowski <krzk+dt@kernel.org>,
  Conor Dooley <conor+dt@kernel.org>,  Arnd Bergmann <arnd@arndb.de>,
  Thomas Petazzoni <thomas.petazzoni@bootlin.com>,  Steam Lin
 <STLin2@winbond.com>,  linux-arm-kernel@lists.infradead.org,
  openbmc@lists.ozlabs.org,  devicetree@vger.kernel.org,
  linux-kernel@vger.kernel.org,  Krzysztof Kozlowski <krzk@kernel.org>,
  Conor Dooley <conor.dooley@microchip.com>,  stable@vger.kernel.org
Subject: Re: [PATCH v3 0/5] arm64: dts: nuvoton: Improve MA35D1 support
In-Reply-To: <ae2ac3ff-d009-4855-bfad-182d279f3cb6@gmail.com> (Jacky Huang's
	message of "Thu, 10 Dec 2026 13:47:56 +0800")
References: <20261209-perso-ma35d1-upstream-dts-v3-0-ea3af72cf809@bootlin.com>
	<8a7594228415300dae98b6cbedd7f748a5c10d8c.camel@codeconstruct.com.au>
	<ae2ac3ff-d009-4855-bfad-182d279f3cb6@gmail.com>
User-Agent: mu4e 1.12.12; emacs 30.2
Date: Thu, 10 Dec 2026 10:40:04 +0100
Message-ID: <87ecbp1nkb.fsf@bootlin.com>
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

Hello,

> I noticed one issue with the ordering of patches 4 and 5. With the
> updated clock driver
> in clk-nuvoton (4154c8b3d3bc), hxt_gate falls back to the registered
> clock name
> "clk_hxt" when the DT has no named "hxt" input. Patch 4 removes that
> output name
> before patch 5 adds clock-names, so hxt_gate can be left without a
> parent at the
> intermediate commit.

That's actually right, thanks for pointing that.

> I'd suggest dropping patch 4 and applying patch 5 while keeping
> clock-output-names =3D "clk_hxt".
> The controller can still find the crystal through its named "hxt" input;
> the output name doesn't
> need to change.

I'd still like to remove the output name, since it becomes redundant
once the input is named. So rather than dropping patch 4, I'll invert 4
and 5. Since the patches touch the same context it's going to conflict,
so I'll respin the 2 last patches.

Thanks,
Miqu=C3=A8l

