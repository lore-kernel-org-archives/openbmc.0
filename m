Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89C54606A32D
	for <openbmc@archiver.kernel.org>; Wed,  9 Dec 2026 13:55:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=I7mTVVM0
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jky5v373Bz2yMK;
	Thu, 10 Dec 2026 00:55:31 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796824531;
	cv=none; b=nbt7QO02K8AGCSh4sXRgpKizaZYbGbleHe+6vkbXmRfObQBc26wyZWCMPD6WuOsysvJ2HtoOVyLWBSWqFWJuuYEqGxkTHLo5y7UUtJ/aW5TQT8NgTJzc3kgiIcOP7kEjqad21OXnTfYjQxoA4QlFkIB+GG1mmVjtJeqdNmj2HFLZNZx0mBniucIjHJz8WEnPqwGUu28r+xyBAEnYaPuU+IVXsDQZeONFZWHox0NC/6uvY2IWL8z3Dy8Z3XbJaS3QHgyg1qvHWYWAg2KOXCtA79Prwxiq9Mv7sBi2cvFzhq48g+G4tmXlB8nd0R9XvohTNCFUhbc3gVt7408sa+p9Yw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796824531; c=relaxed/relaxed;
	bh=GXZuIO54sDHmAR38hPhUKxQcYpHdeFEipzWPrFK3FYY=;
	h=From:Subject:Date:Message-Id:MIME-Version:Content-Type:To:Cc; b=DVxdiMlS3LeZAvvZR4Wa/67V/s3GAIuAUDKmJPBacL2HOV0WEr/oJrxShsI9QdlhjqTEgpp9PkW+MTh2Z64rT1rET/MpsT06OBnPTo+7MdEf2YKXudD6WBGZ9Fa2NF/Z0mORxxdTJSmSwH3CGb8DSGl6zlx+mvc/tLi6Ucmg9ZfxkeyjtuziqenZLb0M7cmofRiNDgG2SvLXk7xfwPORRNMitVmS+b+MmLLSgTrStqfJSBGtVAejcoxIAHVEK+hh9g812A2VoAXTVn5Z9I+VX0ert4IpdEAGQoLw1erwG4vOip0gOKLPEo8l9bzF3iUcWuvTS7kM6vhw+2E5VKFAyw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com; dkim=pass (2048-bit key; unprotected) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=I7mTVVM0; dkim-atps=neutral; spf=pass (client-ip=185.171.202.116; helo=smtpout-04.galae.net; envelope-from=miquel.raynal@bootlin.com; receiver=lists.ozlabs.org) smtp.mailfrom=bootlin.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=I7mTVVM0;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=bootlin.com (client-ip=185.171.202.116; helo=smtpout-04.galae.net; envelope-from=miquel.raynal@bootlin.com; receiver=lists.ozlabs.org)
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jky5s6rXKz2xsW
	for <openbmc@lists.ozlabs.org>; Thu, 10 Dec 2026 00:55:28 +1100 (AEDT)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 29697C08CA2;
	Wed,  9 Dec 2026 13:55:38 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 103DF601DE;
	Wed,  9 Dec 2026 13:55:24 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id B632011ED1862;
	Wed, 09 Dec 2026 14:55:11 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796824522; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding; bh=GXZuIO54sDHmAR38hPhUKxQcYpHdeFEipzWPrFK3FYY=;
	b=I7mTVVM0uMZoRq8AOUmdvmtJxSAkz/Q9qzeDQe70MySOYmUgHD+jgrX9tWsq6s0yU7oYu9
	UzzgOMqk6FAo7/FyLi7amnuLtLe9N6lKP+7Ya50bslXdmycCvIRlWnikjB4Ygd+zm4W7xG
	35rhChM6bMXQmvuPHno3c8nd6T4HQV0P4hGngV3miSYXQvVCXI2xRGjsohk60GQtAu9qZk
	Bb9FLQahljKRHLhsAiTCS+r+66eMNb5yNewDZ599vLXo8RNrD3uYYybCmUxaQ75aGa3ef8
	iWFA0gJkzJfJAdghOH+voGMI7AUrKLCCg4tanPJm9VdCwVimO28UnwEkF9cOkQ==
From: Miquel Raynal <miquel.raynal@bootlin.com>
Subject: [PATCH v3 0/5] arm64: dts: nuvoton: Improve MA35D1 support
Date: Wed, 09 Dec 2026 14:55:08 +0100
Message-Id: <20261209-perso-ma35d1-upstream-dts-v3-0-ea3af72cf809@bootlin.com>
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
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/43NTQ7CIBCG4asY1o6BoT/WlfcwLihMLYktDSDRN
 L27tBvjxrh8v2SemVkgbymw025mnpIN1o055H7HdK/GG4E1uRlyrPhRSJjIBweDkqUR8JhC9KQ
 GMDFA03SVMISaC83y/eSps8/Nvlxz9zZE51/bqyTW9R81CeDQtijrztRaajy3zsW7HQ/aDWx1E
 36shhe/LMyW5JqwLFXBRfdtLcvyBq08F0cQAQAA
X-Change-ID: 20260813-perso-ma35d1-upstream-dts-99f61de2c01c
To: Jacky Huang <ychuang3@nuvoton.com>, Shan-Chun Hung <schung@nuvoton.com>, 
 Andrew Jeffery <andrew@codeconstruct.com.au>, 
 Avi Fishman <avifishman70@gmail.com>, Tomer Maimon <tmaimon77@gmail.com>, 
 Tali Perry <tali.perry1@gmail.com>, Patrick Venture <venture@google.com>, 
 Nancy Yuen <yuenn@google.com>, Benjamin Fair <benjaminfair@google.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Arnd Bergmann <arnd@arndb.de>
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
 Steam Lin <STLin2@winbond.com>, linux-arm-kernel@lists.infradead.org, 
 openbmc@lists.ozlabs.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Krzysztof Kozlowski <krzk@kernel.org>, 
 Miquel Raynal <miquel.raynal@bootlin.com>, 
 Conor Dooley <conor.dooley@microchip.com>, stable@vger.kernel.org
X-Mailer: b4 0.14.3
X-Last-TLS-Session-Version: TLSv1.3
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

I am in possession of an MA35D1 NuMaker board. The SPI controller has
been contributed, but:
1- it lacks a DT description
2- it does not work with current clock driver
   [fixed]
3- it can be improved
   [done]

This series is addressing #1.

Signed-off-by: Miquel Raynal <miquel.raynal@bootlin.com>
---
Changes in v3:
- No change, just resending the DT bits alone since the clock bits have
  been applied.
- Link to v2: https://lore.kernel.org/r/20260904-perso-ma35d1-upstream-dts-v2-0-30ce255a401f@bootlin.com

Changes in v2:
- Edit the binding file to mention the new compatible.
- Add a model and a compatible for that board.
- Link to v1: https://lore.kernel.org/r/20260813-perso-ma35d1-upstream-dts-v1-0-bb237fd7c3c2@bootlin.com

---
Miquel Raynal (5):
      dt-bindings: nuvoton: Add NuMaker compatible
      arm64: dts: nuvoton: Add QSPI0 node
      arm64: dts: nuvoton: Add NuMaker board
      arm64: dts: nuvoton: ma35d1: Drop HXT clock output name
      arm64: dts: nuvoton: ma35d1: Add LXT crystal and clock-names

 .../bindings/arm/nuvoton/nuvoton,ma35d1.yaml       |  6 +++-
 arch/arm64/boot/dts/nuvoton/Makefile               |  1 +
 arch/arm64/boot/dts/nuvoton/ma35d1-iot-512m.dts    |  7 +++-
 arch/arm64/boot/dts/nuvoton/ma35d1-numaker.dts     | 42 ++++++++++++++++++++++
 arch/arm64/boot/dts/nuvoton/ma35d1-som-256m.dts    |  7 +++-
 arch/arm64/boot/dts/nuvoton/ma35d1.dtsi            | 14 +++++++-
 6 files changed, 73 insertions(+), 4 deletions(-)
---
base-commit: 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4
change-id: 20260813-perso-ma35d1-upstream-dts-99f61de2c01c

Best regards,
-- 
Miquel Raynal <miquel.raynal@bootlin.com>


