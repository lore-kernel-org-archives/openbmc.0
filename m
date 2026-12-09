Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF522606A32F
	for <openbmc@archiver.kernel.org>; Wed,  9 Dec 2026 23:03:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=codeconstruct.com.au header.i=@codeconstruct.com.au header.a=rsa-sha256 header.s=2022a header.b=hfy9q5Lo
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jlBFc2XSWz30DZ;
	Thu, 10 Dec 2026 10:03:00 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=203.29.241.158
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796857380;
	cv=none; b=e8cUrxdjKnLFVPZexew7HBSCb5mqMv8slXQgAwGJfiWE+EG83WjRJ9Vwm320TlXY0m0dFar/bOqOAb1JT0afacUTMF7hxfZa/VO6uhQwvaqOVhswkIRJFlUr8kAKJN/9wyG06n0sEQNXnP7nl6EfWLUgcPkem+lv/vypPgslJRzvd00+d0A1ofp3TD0djRYTC+qWBrrW3XMI2P0fvc4h6H4tpKduEAFE3yxaWrdEA+S+OAarLWE+oLNp1858XK6LMBvrTeNojp8gcCU7OiWYKGdp71PFVqEWdhsG4/tNpZS/wkBcWyYUbUA2TQMfbRuN4zDWrcZrSU3JkIcwqkfLDg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796857380; c=relaxed/relaxed;
	bh=+vYoDezEqFdwMQJ3JgOnpPm9zfjrFSPRUS5ilabWrg0=;
	h=Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:
	 Content-Type:MIME-Version; b=Itx9BCxnohaoHAV5ZqxTYWiH7ukYMPrJBe/blx7Bj9AkGr3oE2SEHzZEmogXYCKSPPkOe5B3h3jI0z/gevIOEFDIP36iLFMTpqOLeETieK7WohRxxbdajlPHiD3UtbuYy1Jp1Gbr5as/Px+en/cFboHa30PSqN+G5Om2+5wjTzoQkjB2avrgjzhpw2oJdmej/6kFEedWQ/+/AVxSp236n9fB5ehomo8vcFNzNvNMHJaYFGmx1H5WtoeYluZdfIX3cKlX2HLguZRuA/Tuu/kgiU5Rbpidquu37wpPgBFc70q8PaAqZSPyr7ZLp0yzx0iqkd3PXc8IW4vMlewIXly/Dw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=codeconstruct.com.au; dkim=pass (2048-bit key; unprotected) header.d=codeconstruct.com.au header.i=@codeconstruct.com.au header.a=rsa-sha256 header.s=2022a header.b=hfy9q5Lo; dkim-atps=neutral; spf=pass (client-ip=203.29.241.158; helo=codeconstruct.com.au; envelope-from=andrew@codeconstruct.com.au; receiver=lists.ozlabs.org) smtp.mailfrom=codeconstruct.com.au
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=codeconstruct.com.au
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=codeconstruct.com.au header.i=@codeconstruct.com.au header.a=rsa-sha256 header.s=2022a header.b=hfy9q5Lo;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=codeconstruct.com.au (client-ip=203.29.241.158; helo=codeconstruct.com.au; envelope-from=andrew@codeconstruct.com.au; receiver=lists.ozlabs.org)
Received: from codeconstruct.com.au (pi.codeconstruct.com.au [203.29.241.158])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jlBFZ3C2wz2xnW
	for <openbmc@lists.ozlabs.org>; Thu, 10 Dec 2026 10:02:58 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=codeconstruct.com.au; s=2022a; t=1796857376;
	bh=+vYoDezEqFdwMQJ3JgOnpPm9zfjrFSPRUS5ilabWrg0=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=hfy9q5Lod5bnon0Wfgo0wxrE7zBYUJdE34MX0TZJQp760Vd8/vE1mcIyM5LDZJWZg
	 Le+xiAWuLoovxuFhPw+h35OnMxUFOiXNZ9sqE8tSSrAt++F8oSQhsdIMvXiAMBMJBD
	 5+gCNlhuoLjm937HTOxeNE4XbY7NEoHQHh3CG1VVBjhzNGG23RofqPILPlWcE0pAJf
	 bK/LNhDiQaYtiFwt0tzx5BqCDs1CC3NErbclpM6971QVudRfjOKD/9e9/8JcSkTagn
	 +rhF5dxKNzkBIvFCyDyJX4Thz9SVXRvXVQLqXYQxkn37jgGJ2xMY1pEhTXl9BVCeo/
	 q7ul0OleQa2aQ==
Received: from [192.168.68.117] (unknown [180.150.112.139])
	by mail.codeconstruct.com.au (Postfix) with ESMTPSA id EC0F06017F;
	Thu, 10 Dec 2026 07:02:53 +0800 (AWST)
Message-ID: <8a7594228415300dae98b6cbedd7f748a5c10d8c.camel@codeconstruct.com.au>
Subject: Re: [PATCH v3 0/5] arm64: dts: nuvoton: Improve MA35D1 support
From: Andrew Jeffery <andrew@codeconstruct.com.au>
To: Miquel Raynal <miquel.raynal@bootlin.com>, Jacky Huang
	 <ychuang3@nuvoton.com>, Shan-Chun Hung <schung@nuvoton.com>, Avi Fishman
	 <avifishman70@gmail.com>, Tomer Maimon <tmaimon77@gmail.com>, Tali Perry
	 <tali.perry1@gmail.com>, Patrick Venture <venture@google.com>, Nancy Yuen
	 <yuenn@google.com>, Benjamin Fair <benjaminfair@google.com>, Rob Herring
	 <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
	 <conor+dt@kernel.org>, Arnd Bergmann <arnd@arndb.de>
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>, Steam Lin
	 <STLin2@winbond.com>, linux-arm-kernel@lists.infradead.org, 
	openbmc@lists.ozlabs.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Krzysztof Kozlowski <krzk@kernel.org>, Conor
 Dooley <conor.dooley@microchip.com>, stable@vger.kernel.org
Date: Thu, 10 Dec 2026 09:32:53 +1030
In-Reply-To: <20261209-perso-ma35d1-upstream-dts-v3-0-ea3af72cf809@bootlin.com>
References: 
	<20261209-perso-ma35d1-upstream-dts-v3-0-ea3af72cf809@bootlin.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-0+deb13u1 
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
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 2026-12-09 at 14:55 +0100, Miquel Raynal wrote:
> I am in possession of an MA35D1 NuMaker board. The SPI controller has
> been contributed, but:
> 1- it lacks a DT description
> 2- it does not work with current clock driver
> =C2=A0=C2=A0 [fixed]
> 3- it can be improved
> =C2=A0=C2=A0 [done]
>=20
> This series is addressing #1.
>=20
> Signed-off-by: Miquel Raynal <miquel.raynal@bootlin.com>
> ---
> Changes in v3:
> - No change, just resending the DT bits alone since the clock bits have
> =C2=A0 been applied.
> - Link to v2: https://lore.kernel.org/r/20260904-perso-ma35d1-upstream-dt=
s-v2-0-30ce255a401f@bootlin.com
>=20
> Changes in v2:
> - Edit the binding file to mention the new compatible.
> - Add a model and a compatible for that board.
> - Link to v1: https://lore.kernel.org/r/20260813-perso-ma35d1-upstream-dt=
s-v1-0-bb237fd7c3c2@bootlin.com
>=20
> ---
> Miquel Raynal (5):
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 dt-bindings: nuvoton: Add NuMaker compatib=
le
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 arm64: dts: nuvoton: Add QSPI0 node
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 arm64: dts: nuvoton: Add NuMaker board
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 arm64: dts: nuvoton: ma35d1: Drop HXT cloc=
k output name
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 arm64: dts: nuvoton: ma35d1: Add LXT cryst=
al and clock-names

I've applied patches 1-3 to bmc/linux nuvoton/arm64/dt as Jacky had
already provided tags for them. I've conservatively not applied 4 and 5
for the moment, pending Jacky's review, though I have no concern with
them myself.

Thanks,

Andrew

