Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2585C606A338
	for <openbmc@archiver.kernel.org>; Tue, 22 Dec 2026 10:18:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=1Z9wZfHm
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jtrgr6cSTz30Yb;
	Tue, 22 Dec 2026 21:18:48 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::102f"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797934728;
	cv=none; b=YYTzltrVUHv25YvcYh3Pc55ftAf15N8VXBIoTeLCvwlnijhYXlVseNSg6RmcxBNQyah5O3KoD8L+ZIqnAqbAHxY/2Vg4ue62WEC3hE3eu7YNCC9jqiYwsZhnxsEAmKvfUp6sBEY0n/AHANA5neB+IK31dCLlGCLe4WUweHMMbQSAzQnaB00c2EAhr+/airIirv5X3HIYExUPixR5+aW4GnRrH0fDRq7vXS0el7mtAlkqMpW6XR9ji4eewO+GEh7wSC5Q/UXNQKH1mlVjM6eSSEf+fueF13O9B04w06ySvHVr+3XYEEQCV6IE3giA24BFIeKiqvyVquFQy4+ZCnwmyA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797934728; c=relaxed/relaxed;
	bh=v+qPp1FMJQ0jmIxrwnZSkhJGIUxLE5GI2JuU79wg/R0=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version; b=dxTo9s2Ksih/rSjyMBluMi8RouU0wu6ldaXlQX48xU3KGrO4ZjXKlOqV7emuxsBq/19LejgkGn7vSKHPqT3VLaKLrjfNNN+Xcm9VgMLMtYCH2xZTnx3Z+TEOwOY359T1dgzu8w7KMSvhNtz8Z/cnzlXrbOE1Zfr2r1J5f42Ev4dnZi4Bsfz7/sxxrE3XA5hEnKULKqFGLlpey2wXcBjzVC7ICHjiXvrHa/ofv7YnR3gLnp21PvXnb+IKtW9vwxn1iXPy0xgBtnOoRGGXKekJVtpLM48/+Vrr8T3LjKxZwxiVHEnC7pZZzd4xcJgKpNxRyf57J9EEAgdnHmnIK0f5XQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=wkennington.com; dkim=pass (2048-bit key; unprotected) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=1Z9wZfHm; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::102f; helo=mail-pj1-x102f.google.com; envelope-from=william@wkennington.com; receiver=lists.ozlabs.org) smtp.mailfrom=wkennington.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=wkennington.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=1Z9wZfHm;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=wkennington.com (client-ip=2607:f8b0:4864:20::102f; helo=mail-pj1-x102f.google.com; envelope-from=william@wkennington.com; receiver=lists.ozlabs.org)
Received: from mail-pj1-x102f.google.com (mail-pj1-x102f.google.com [IPv6:2607:f8b0:4864:20::102f])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jtrgq25FPz2yk0
	for <openbmc@lists.ozlabs.org>; Tue, 22 Dec 2026 21:18:46 +1100 (AEDT)
Received: by mail-pj1-x102f.google.com with SMTP id 98e67ed59e1d1-3bb70e0be6fso365790a91.2
        for <openbmc@lists.ozlabs.org>; Tue, 22 Dec 2026 02:18:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=wkennington.com; s=google; t=1797934724; x=1798539524; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=v+qPp1FMJQ0jmIxrwnZSkhJGIUxLE5GI2JuU79wg/R0=;
        b=1Z9wZfHmu3Qw/zcGMVOFHz0k9CoiWBMo77zkc/ej4H3tMurGMxf3lD2LklKHGWumHS
         Azb4JgV1Z5mH7HSR4m3Ihha4nxRihjpSLWlgIV8yjPL7Lp5/3d0jk6coohaBYkZ3Eyrh
         l/KqOP7FSAfZiXxaDDHOqEDYdDLcYIjeZWd2DetnNs1MUIKg9kQ05QAmBGEFuR6Vy8LJ
         SKHZlNba8MD/QezsMUAv+DLTqxQxOdniVWpehW9ITU93kHecqz4d3mOd7pjCZOSerP7U
         kmwEdynoduC4ZE6IN3+28SQZMNEocnNiiwTRpsn/0EmbGUpVzbFZ25ByG5zNPmO0ZVrJ
         w1ew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797934724; x=1798539524;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=v+qPp1FMJQ0jmIxrwnZSkhJGIUxLE5GI2JuU79wg/R0=;
        b=YVexjoibUFePiHDigGyV33yXXzYcwS4NiiuHz6EnIO6wYETQOrF40KUaPw8m18xeg4
         VhQoGkpENRj+ADHwFrlbq7VjcChH6aqdVrKq1sKfCzvtzFS6nbJxd/sgvqlgKUFZRo7E
         Cv7wffy1QZbkm8FiU2c3gQv5svzVbUvgpQkxZi+CnxZ6cuHm1XomRvKhkdH8nUg1L710
         0llIJv8QVCoohXNQ8PG+hn6C5lXTkcM8si0PA1d/y2oGEqtKBpVJBMMfb5XGIU9hJBa4
         kwPwfxx8rNsi5BnBgchq2LLfafwqM2zOuifOJ9iFC3ZrnAgq5piX3F5uGIHMPJrKm9V/
         rWQw==
X-Forwarded-Encrypted: i=1; AL+hErErci8vlk6nO9lVVBJMDLg9prg1gPfmVCLLAOX4Kp02EJWE1Frp7EGq3lL0ed4XuCP22/eAzDM7@lists.ozlabs.org
X-Gm-Message-State: AB4q+uHDJDBbV3YaIc0H4wk1zzgyWVbne4j7TjcDvW/P4E4QOniVgdEO
	E79v7HDQMzHWp7+AAz95Voltpt7flXKQKLwUDQwNDciAI+Mmizqo85zD1/qulLXJsxg=
X-Gm-Gg: AZFdTZdcbmKhBXtXBLgaDDT4XIPUD8VqW3WMNGDQuMUKNRNsfFGEIQ494mBUZuN5bDJ
	S/L5fUdbqFKVUhNCGu4s0q2BOYmivaR9L50gvPGbSuR7ec5ReWDbeThNx/+0rTumsJc6eRio/mU
	gBlCA+yaq1Sfgkl5P1lP3wvNFiN7CzbuBnFSh/yRTPsXQhzj/SSiyzWZ7OhtMSPw8yaGaYhXw4C
	6QDmjEI2H3ODy7RrGap6P7fBI9E1bFGPv1MkyzpEs0yF3UEMu0mGoMdNtxxQjWoi+GFJTqvLW0Y
	e6HwwH/wCCr4P2m8avqbNwlOsWi9rJJYdql9C4ZLaSzWM6W7cdPMoBc3nTYBm4Rc2v3bIyBOjSf
	bbmdSg0+k5Pm6zgRP4iTIVGMaSKNMGfHIPAquopIyvjCYl7TeENHydj0coe5VHtEvgvW81D2ER/
	UAtpf8PRDojBnvFcJ0ICs1u6cmHcva+oftFAI8qDkuplelDO5ueOsfwmNdL2Mn5MRVPYGWS/+9c
	l5G7SxChWmvWY77NOwZ3ycXFPx446CdPFh8EJuXdsroDi1Zxc0wYEFB7lzIEKyLa/APQ4nwGias
	OJsJsSqKNCMdyD78eeQGZRKaRAK/hbsX3C9CVOLaNCjzMJhNg657Yuw4bVDgY4dzGFMygatgaD9
	sMBH8H3ala8C17DS+PYls1a2AUab0gcdCqcw=
X-Received: by 2002:a17:90b:3941:b0:3b9:b659:5621 with SMTP id 98e67ed59e1d1-3bbbb9d8990mr1248352a91.58.1797934724188;
        Tue, 22 Dec 2026 02:18:44 -0800 (PST)
Received: from wak.c.googlers.com.com (115.163.82.34.bc.googleusercontent.com. [34.82.163.115])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb75416c47sm11781720a91.13.2026.12.22.02.18.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 02:18:43 -0800 (PST)
From: "William A. Kennington III" <william@wkennington.com>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Tomer Maimon <tmaimon77@gmail.com>,
	=?UTF-8?q?Jonathan=20Neusch=C3=A4fer?= <j.neuschaefer@gmx.net>
Cc: Andrew Jeffery <andrew@codeconstruct.com.au>,
	Avi Fishman <avifishman70@gmail.com>,
	Tali Perry <tali.perry1@gmail.com>,
	Patrick Venture <venture@google.com>,
	Nancy Yuen <yuenn@google.com>,
	Benjamin Fair <benjaminfair@google.com>,
	Stanley Chu <yschu@nuvoton.com>,
	Jim Liu <JJLIU0@nuvoton.com>,
	devicetree@vger.kernel.org,
	openbmc@lists.ozlabs.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] dt-bindings: soc: nuvoton: npcm-gcr: Add nuvoton,disable-gfx
Date: Tue, 22 Dec 2026 10:18:42 +0000
Message-ID: <20261222101842.848164-1-william@wkennington.com>
X-Mailer: git-send-email 2.56.0.567.gdb80ae8cd5-goog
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
Content-Transfer-Encoding: 8bit
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Headless NPCM8xx platforms that do not use BMC graphics need firmware
(such as U-Boot) to lock the host-facing Graphics Core off via the GCR
Module Disable Lock Register (MDLR bit 3, GFXOFF) and skip selecting
GFX_PLL as the pixel clock source.

The host-facing Graphics Core has no BMC platform device node in
devicetree (nuvoton,npcm845-gfxi only describes the separate status
snooping block used by VCD), and MDLR is a GCR register. Document a
boolean nuvoton,disable-gfx property on nuvoton,npcm845-gcr so a single
firmware build can serve both graphics-enabled and headless boards via
their devicetrees.

Signed-off-by: William A. Kennington III <william@wkennington.com>
---
Notes:
- Companion U-Boot patch: "board: nuvoton: arbel: Allow disabling
  GFX via devicetree" (sent to u-boot@lists.u-boot-project.org).
- YAML parsed cleanly with PyYAML and passed checkpatch.pl --strict
  (dt-validate is not installed on this host).

 .../soc/nuvoton/nuvoton,npcm-gcr.yaml         | 24 +++++++++++++++++++
 1 file changed, 24 insertions(+)

diff --git a/Documentation/devicetree/bindings/soc/nuvoton/nuvoton,npcm-gcr.yaml b/Documentation/devicetree/bindings/soc/nuvoton/nuvoton,npcm-gcr.yaml
index 9f6f009ec991..8ee3cc69d876 100644
--- a/Documentation/devicetree/bindings/soc/nuvoton/nuvoton,npcm-gcr.yaml
+++ b/Documentation/devicetree/bindings/soc/nuvoton/nuvoton,npcm-gcr.yaml
@@ -32,10 +32,28 @@ properties:
   reg:
     maxItems: 1
 
+  nuvoton,disable-gfx:
+    type: boolean
+    description:
+      Disable the host-facing BMC Graphics Core (GFX) via the GCR Module
+      Disable Lock Register (MDLR.GFXOFF) and skip GFX pixel clock setup
+      on headless boards that do not use BMC graphics.
+
 required:
   - compatible
   - reg
 
+allOf:
+  - if:
+      not:
+        properties:
+          compatible:
+            contains:
+              const: nuvoton,npcm845-gcr
+    then:
+      properties:
+        nuvoton,disable-gfx: false
+
 additionalProperties:
   type: object
 
@@ -52,3 +70,9 @@ examples:
         idle-states = <2>;
       };
     };
+  - |
+    gcr: system-controller@f0800000 {
+      compatible = "nuvoton,npcm845-gcr", "syscon";
+      reg = <0xf0800000 0x1000>;
+      nuvoton,disable-gfx;
+    };
-- 
2.98.0.rc2.307.g244b56dba8-goog


