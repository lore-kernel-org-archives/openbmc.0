Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6731C606A325
	for <openbmc@archiver.kernel.org>; Sat, 12 Dec 2026 06:26:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=codeconstruct.com.au header.i=@codeconstruct.com.au header.a=rsa-sha256 header.s=2022a header.b=lfneHQdd
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jmc055G9Cz3bb2;
	Sat, 12 Dec 2026 17:26:13 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=203.29.241.158
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797056773;
	cv=none; b=JfIJ4WVmlQa1yxhthqQey4w0KdLGR5+Wl6VTBbaZG2W4esL1TfxhVrmlWRUHR+ZzgHlsg8cyHh8MZ6RLmRnmqUWLh+XYWIrMUvqr528GoRP8ff7+o37oAN7rCxZJ9MA/dSzGjn59qnVQOQl7HQB+tT/UhEVtmPf2uV9bHOTYxo+5ZxaFR22Nt5VgEUYFvIIzbiNTuAdcgQqS/lovoL5/nKDiQQRQZo2NlEUCRTg1/phtqRhqPGFMqA2dLTH5lrRQRSkpVgWqq0FGNyBqtAdLnwYG6mTyxP40qdtW2VdrIpiVGGva78rV2KUeBHh9YtGJh/jh+tnMstpwaWYY2XNb7Q==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797056773; c=relaxed/relaxed;
	bh=r1+YiVt8Y2/qm30DNw6NXDuh/xhJQyHOUbWPW+Mo5co=;
	h=Message-ID:Subject:From:To:Cc:Date:Content-Type:MIME-Version; b=BCRWDsaAjUcaVkYdXDg9CSzK5yuWEWg6l+WwAvFpK5JJ+2sZvvWtxBSkBQiQuATFDUOH69fYvoLKELLo1aAJjEAsV6nnXLxmozkiVyHN0jJDoF0jOY3CylwtVRIT/xGzZO+Wc/SZOm9S+B3vQhoInu0swuiqTSyz050SxjQHP7Uzy6ix6VAolFwLr3gdULCeBhZRLsAnCAMtyuE6vhnIyQARxqMF59kKCGiStEGLPGnef+F4V3Ka3jDx3mDI/znwleqJBYs0fgA3uzVOPrphlRPHbEF+FiCTRsk1BfTz3YWvfIaGJlOgVqS36dMGVcRB3YbF6yNMc2MgErwL6sRQVQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=codeconstruct.com.au; dkim=pass (2048-bit key; unprotected) header.d=codeconstruct.com.au header.i=@codeconstruct.com.au header.a=rsa-sha256 header.s=2022a header.b=lfneHQdd; dkim-atps=neutral; spf=pass (client-ip=203.29.241.158; helo=codeconstruct.com.au; envelope-from=andrew@codeconstruct.com.au; receiver=lists.ozlabs.org) smtp.mailfrom=codeconstruct.com.au
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=codeconstruct.com.au
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=codeconstruct.com.au header.i=@codeconstruct.com.au header.a=rsa-sha256 header.s=2022a header.b=lfneHQdd;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=codeconstruct.com.au (client-ip=203.29.241.158; helo=codeconstruct.com.au; envelope-from=andrew@codeconstruct.com.au; receiver=lists.ozlabs.org)
Received: from codeconstruct.com.au (pi.codeconstruct.com.au [203.29.241.158])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jmc046X3hz2yjV
	for <openbmc@lists.ozlabs.org>; Sat, 12 Dec 2026 17:26:12 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=codeconstruct.com.au; s=2022a; t=1797056772;
	bh=r1+YiVt8Y2/qm30DNw6NXDuh/xhJQyHOUbWPW+Mo5co=;
	h=Subject:From:To:Cc:Date;
	b=lfneHQddcYW27JLXyZ7wS9jLU4T5kmMWzSQFAujiGAhJHbZa+82GzOCn5aLhLn00s
	 08rP7eqVWwom8WLHSrrBSIPL4odJ+1EhBvTyBkf1IUTFFdDbfZFYAxFPcNVi2cVvv3
	 fSC3DjGKEdNcI26C+gE1dcnPoT9hamq/mcDBirrakoVf7eRy0RFvFUqpaVEFwS2X+5
	 WkZal3D2t6d8emNOnrg0PdnkDNf2wXmLUwoUX/yBkeNyympE4dZ3ShQOOrHGHyLLvR
	 U7ID0JvcCwlnGrxH+WVpG5v4YMuW5QRgZnlX/juvkFvYQjpfnpgFyoNke5HkjfuUwm
	 WOns0EI0QDv8A==
Received: from [192.168.68.117] (unknown [180.150.112.139])
	by mail.codeconstruct.com.au (Postfix) with ESMTPSA id 041A160866;
	Sat, 12 Dec 2026 14:26:11 +0800 (AWST)
Message-ID: <740a32b8d72393b93eaf0c5aa6942589358d7684.camel@codeconstruct.com.au>
Subject: [GIT PULL] nuvoton: First batch of arm64 devicetree changes for v7.5
From: Andrew Jeffery <andrew@codeconstruct.com.au>
To: soc@lists.linux.dev
Cc: linux-arm-kernel@lists.infradead.org, openbmc@lists.ozlabs.org, 
	linux-kernel@vger.kernel.org, Joel Stanley <joel@jms.id.au>
Date: Sat, 12 Dec 2026 16:56:11 +1030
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

We have added the NuMaker MA35D DTS from Miquel this time around, with
some other smaller additions to the broader MA35D support.

Please pull!

Andrew

The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4=
:

  Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)

are available in the Git repository at:

  https://git.kernel.org/pub/scm/linux/kernel/git/bmc/linux.git tags/nuvoto=
n-arm64-7.5-devicetree-0

for you to fetch changes up to 16f04d7fb5ed4ba7f83228dc061e9ed8a63e7959:

  arm64: dts: nuvoton: Add WDT node for MA35D1 SoC (2026-12-10 12:02:10 +10=
30)

----------------------------------------------------------------
nuvoton: First batch of arm64 devicetree changes for v7.5

New platforms:

- NuMaker

  Nuvoton MA35D SoC is used on the NuMaker SoM, itself plugged onto a carri=
er
  board labelled NuMaker.

Updated platforms:

- MA35D1: Add CAN, QSPI and WDT nodes

----------------------------------------------------------------
Miquel Raynal (3):
      dt-bindings: nuvoton: Add NuMaker compatible
      arm64: dts: nuvoton: Add QSPI0 node
      arm64: dts: nuvoton: Add NuMaker board

Zi-Yu Chen (2):
      arm64: dts: nuvoton: ma35d1: add CAN nodes
      arm64: dts: nuvoton: Add WDT node for MA35D1 SoC

 .../bindings/arm/nuvoton/nuvoton,ma35d1.yaml       |  6 +-
 arch/arm64/boot/dts/nuvoton/Makefile               |  1 +
 arch/arm64/boot/dts/nuvoton/ma35d1-numaker.dts     | 42 ++++++++++++
 arch/arm64/boot/dts/nuvoton/ma35d1-som-256m.dts    | 32 +++++++++-
 arch/arm64/boot/dts/nuvoton/ma35d1.dtsi            | 74 ++++++++++++++++++=
++++
 5 files changed, 153 insertions(+), 2 deletions(-)
 create mode 100644 arch/arm64/boot/dts/nuvoton/ma35d1-numaker.dts

