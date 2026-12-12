Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 216ED606A31D
	for <openbmc@archiver.kernel.org>; Sat, 12 Dec 2026 07:02:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=codeconstruct.com.au header.i=@codeconstruct.com.au header.a=rsa-sha256 header.s=2022a header.b=CSIVyWTs
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jmcpJ0tfrz3bbx;
	Sat, 12 Dec 2026 18:02:48 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=203.29.241.158
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797058967;
	cv=none; b=ooRjWQbOP4+uGUyCGdcCbrIpbJTDKMjBzfOrB4F2b/J5Giv45q/ZCujXe8tiuNEy2TkNCyjqqPam7/Z0omahSHXyLkTabPXCvPHQhPDrCNYhPn2cxlBf3Gn57aMEt00TmggnB+XOJUboE68FZhXu0RqVUk6B4WXJgiabL1gyKIMbAVi6YkJ8+rpauvGfObOK8N4cW+q8SHibVkht0618HWHmIfRcfPnuTj5kyg1OcniCdhIy58yrPagTtyYsO/rfbop1nOMtx/QRvM8vIwvRdLLJ6SQljmwb5VKmK2H9kzxEhoqo5bHiCeSXns/Pg069UrPgIYLcachFtL3VTvAWAg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797058967; c=relaxed/relaxed;
	bh=Mj5gWy9pMxEEG4ikmk+ga3thTAWrUfk84lsjuabERqk=;
	h=Message-ID:Subject:From:To:Cc:Date:Content-Type:MIME-Version; b=MQ1jhITN4u3QR4jSJJueQCVF6CXIaYLHQM+JYk8gW3d6dFJK/vfry3N3bez4dgweHuTA2B+RS4dvwTB+cTDUAdo10g8X6gHaXXR84llpeO3OUoBXReYs9pDVz1/CW2hu8tH0zMw2q0O2Mg3mKJfL1JLeogZv5ImWFiaEZM79lawnUjhMG3yee2ZWYst7zlr125gqe4AH5jPoCq/CAeAYaAfzxA93NaNbsd4hNq10SGJDTSfRdR1KQQuHrqbMdlar9+K9s+irSfqN/6xZZCLEBvbWQf5bNshCueqBy1J+uH0cDqqD5xPQZrRrxThtY14tVyvLX4YNpEj2+sp35Mq2IQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=codeconstruct.com.au; dkim=pass (2048-bit key; unprotected) header.d=codeconstruct.com.au header.i=@codeconstruct.com.au header.a=rsa-sha256 header.s=2022a header.b=CSIVyWTs; dkim-atps=neutral; spf=pass (client-ip=203.29.241.158; helo=codeconstruct.com.au; envelope-from=andrew@codeconstruct.com.au; receiver=lists.ozlabs.org) smtp.mailfrom=codeconstruct.com.au
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=codeconstruct.com.au
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=codeconstruct.com.au header.i=@codeconstruct.com.au header.a=rsa-sha256 header.s=2022a header.b=CSIVyWTs;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=codeconstruct.com.au (client-ip=203.29.241.158; helo=codeconstruct.com.au; envelope-from=andrew@codeconstruct.com.au; receiver=lists.ozlabs.org)
Received: from codeconstruct.com.au (pi.codeconstruct.com.au [203.29.241.158])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jmcpH3N6zz30WF
	for <openbmc@lists.ozlabs.org>; Sat, 12 Dec 2026 18:02:47 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=codeconstruct.com.au; s=2022a; t=1797058966;
	bh=Mj5gWy9pMxEEG4ikmk+ga3thTAWrUfk84lsjuabERqk=;
	h=Subject:From:To:Cc:Date;
	b=CSIVyWTst8G/rQv4Kenikb7SxxfAo0vuhvgoXtcwjNqZboC77gBhZIvdI6qH9pcSP
	 MBCLWbuCULSLgFRltJQkLFmXFKNniegC49I5kzLhC4YNXwJeORJHvgxrxZpZAFiK5P
	 2xGeo/wzvZzgktv4t54tAd7CmgXcEypR3oBeJLwQGPvSea7tn1Dg2gks9t7iCiBQET
	 dWG2vgXExtDV4FF/7fakr2jXJFr294vofSSdwArfhWrbuYPcSB/jiT7zpGLmCqbTeF
	 ec948ZJXaPAHmGMfV7b9q1q+iSX+0l9cm+Vdx9EHExYSYhiBMp1FhffVf0mDooToxe
	 Ik29iWT36ncQg==
Received: from [192.168.68.117] (unknown [180.150.112.139])
	by mail.codeconstruct.com.au (Postfix) with ESMTPSA id 9D7A060866;
	Sat, 12 Dec 2026 15:02:46 +0800 (AWST)
Message-ID: <a19015d03d889bffd20be3c6d02d0a24cd2cbcb2.camel@codeconstruct.com.au>
Subject: [GIT PULL] nuvoton: First batch of ARM devicetree changes for v7.5
From: Andrew Jeffery <andrew@codeconstruct.com.au>
To: soc <soc@lists.linux.dev>
Cc: linux-arm-kernel@lists.infradead.org, openbmc@lists.ozlabs.org, 
	linux-kernel@vger.kernel.org, Joel Stanley <joel@jms.id.au>
Date: Sat, 12 Dec 2026 17:32:46 +1030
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
X-Spam-Status: No, score=-21.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	INCLUDES_PULL_REQUEST,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_PASS,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello SoC maintainers,

The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4=
:

  Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)

are available in the Git repository at:

  https://git.kernel.org/pub/scm/linux/kernel/git/bmc/linux.git tags/nuvoto=
n-arm-7.5-devicetree-0

for you to fetch changes up to ab4a5520322a625b314febfd7d695424097fc2b2:

  ARM: dts: nuvoton: npcm7xx: Add nuvoton,sysgcr to watchdog nodes (2026-12=
-04 11:52:50 +1030)

----------------------------------------------------------------
nuvoton: First batch of ARM devicetree changes for v7.5

Only a couple of fixes this time around, for the PECI and WDT
controllers.

----------------------------------------------------------------
William A. Kennington III (2):
      ARM: dts: nuvoton: npcm7xx: Fix PECI controller reg offset in APB
      ARM: dts: nuvoton: npcm7xx: Add nuvoton,sysgcr to watchdog nodes

 arch/arm/boot/dts/nuvoton/nuvoton-common-npcm7xx.dtsi | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

