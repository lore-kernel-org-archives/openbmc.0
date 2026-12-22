Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BA04606A336
	for <openbmc@archiver.kernel.org>; Tue, 22 Dec 2026 01:53:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=bRNNlxsd
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jtdSg5jPBz2yl0;
	Tue, 22 Dec 2026 12:53:23 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::631"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797904403;
	cv=none; b=iRtKvc7WcoUOFE1nOncF4+K448kcW8grYpWlMOrKN/pl4zCE5F3+2IPH+k7aUdvFxDinuiFBxqLbSZTmmut5JAg7kSNlWK4NwBYAEB+q0e51dBoc5mzg1m5i7/4RDPmZTPrO0Z+O6YATb4OrT5vNHSJJ+q+eE7d0PR7SBS0iZ3xTO043CQ7Isi7OHRmFBIgOeza0KYgbPvf7aET5fqA/M/nJGavKtIHBCS9kPn+iMnTXNsL1svZqtt1uucJ9ldzp6pzjmMoQt9dNQUS2tD6T1hc1JeeZgMLXLtwL1rHuy+RwcGZ9mqBc7Um1yclyqOEpXU7u3hNmPinbrntgdWBVWg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797904403; c=relaxed/relaxed;
	bh=6H002jG6158FN5H2iZPx1BRl0PznyKbiUKFTnJpteac=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version; b=d7njSelSS5YH1VZw24ecQKs/K4HqXeTnG9cx7HAQZnETRUL4D0yrOvnCffAn5g5/C6+osZQ76Rsf2ROg8Sd60jaRyJB8MCQTY4rYOeWAQsIslgImth/TycDp4jUbZqSFCaxTeFb6sfYKIFDzMqVTcwq/kYE45HUgG0mp7Rfm21WJOrNENWG5WHimxxdRJc7H24sV9mtIs0eMK5MDLUDbHlESYtoelcE618BDj6wCV0FByNbllo1HpE0QXz9z4tvSABeSQacP7fddkvx7tAGJmGuM7YGG0n85QY44npIYU1ivQ1n0FPtyd24MKmIZDVPIb4dFz4i1uGJkvEAYn1C2JA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=wkennington.com; dkim=pass (2048-bit key; unprotected) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=bRNNlxsd; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::631; helo=mail-pl1-x631.google.com; envelope-from=william@wkennington.com; receiver=lists.ozlabs.org) smtp.mailfrom=wkennington.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=wkennington.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=bRNNlxsd;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=wkennington.com (client-ip=2607:f8b0:4864:20::631; helo=mail-pl1-x631.google.com; envelope-from=william@wkennington.com; receiver=lists.ozlabs.org)
Received: from mail-pl1-x631.google.com (mail-pl1-x631.google.com [IPv6:2607:f8b0:4864:20::631])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jtdSd72LVz2ygn
	for <openbmc@lists.ozlabs.org>; Tue, 22 Dec 2026 12:53:20 +1100 (AEDT)
Received: by mail-pl1-x631.google.com with SMTP id d9443c01a7336-2f77259413aso692295ad.0
        for <openbmc@lists.ozlabs.org>; Mon, 21 Dec 2026 17:53:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=wkennington.com; s=google; t=1797904399; x=1798509199; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=6H002jG6158FN5H2iZPx1BRl0PznyKbiUKFTnJpteac=;
        b=bRNNlxsdioUuaDWQ3sA0G2N5mr4AOvdxP7sm5irnhAHle0JL5pIyORE5UqUFMfNA3q
         XgE8Yq7Yer8aXMchbErQiTYuId5kFFjiGIBxMpRIzCIwMYBwdbAbYBNWEVB3lMIHxQ7s
         7RhLntKD2OFz/QRHNk4dfRuPWKrouYWOfA3BPpDzGn1iXRCKVv2e8cDvajhDfXJfOTt5
         2pNJ+nfABGuc2WcPw7QPizzdrlp0Ev6+9dYvpVK+R9WvIG5Jypg8hHNp2UloOUqk+vYY
         qdWguSnLrW0v8yM9srMnk/LGRwnJW8Cu/dtHOZtqT2a+9ymxplYIrFVWEiQB8e49sZ0y
         gHcQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797904399; x=1798509199;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6H002jG6158FN5H2iZPx1BRl0PznyKbiUKFTnJpteac=;
        b=BFQkLzuO8dI88V11J1TJxUqfs5AvX+gEYW0VOHbZ6iGR9j4RME2gjZ14eR2teWeiJT
         IExlogqju8liq2dAFJuch3ihjCg9MDGD6bylrwsYZ5YZ5AKuhKQPZ5sKTOsQHRpIerGq
         3AJUf1YwyX5UfOrV/XbFGI4i8iuYS3lZnYs5nUAinGX6XLLMvJ2i0BpRVQz5E8cOzXlf
         qP68/ECnT3zAf7OOw/EM46MSA/BJiEHAFO4KP092oO9PmLi9nELym7+TohMujDXnWfyB
         VwxX4xmKqc9wk3rLeWrAZr+kSnkF3vZPKksKYW3mLSufBrAnOOLlizrHOrSRugWP/HkA
         lyNA==
X-Forwarded-Encrypted: i=1; AL+hErGGAVJPURjjEJGqA/lkOelWXNrPO9KYlgvdnyV3l0gGiJJ4zUPjy9ZKhAiP00DznLCnDtKpUIdx@lists.ozlabs.org
X-Gm-Message-State: AB4q+uHHUObRqvoPBM3rrVu4mrvBdv7tB2YI81kAT2h30Wb5b4fZEoVr
	jdkMSZBAhoad6SYL8jJqUQ6rAH1C6xtcxxLsF64HAhon91gkvhqO7C+pt5EzY9ySZKw=
X-Gm-Gg: AZFdTZcDarfIEcAp8viE95bCpnuXbpIDh+ISymlsKWDZvIVmnIZggeza/qqd79btFCu
	PFEcXv5FBsSKuak4DeEENT69QcaUG+dl/pzj81ShuU/ogovoUGOboPUfaWOuiUmn1LbKJX3bo2Q
	vUZUZXmiRIzbh0rpeIY6kqNn8xQdiiOl0mCIrvcO9XEEG/WbeWCfxSASzewP8cpLjIEkIhfCv3b
	to//E9MOiMNkKqPw0bzyLEdZPeEUY6hyWimyYGdeS0atFeyeT8cmRlKHBwESbP1IZ0BXD6F1nWV
	m7KX1RuybWqybOtEuJlo8ArE3AJ8tmPGM1cD+k/hjZP5Y0h6GZzT5+IDqClu/CuJE3mFOv8ncEJ
	ucGfndAp7Zbi68qwCZzttSAMHL+2w9lJ5whNgaCSi+li0hcTny5IRmbZZQyE22HPgBYdLJMIO73
	smUXjZbjC4WtL/WE6GRjqsGOEeMTwjhyeFLo+NJUHhQRjgyBtC6HvZpuUiO+4HR/KD51WSwgwsv
	reooA+GoDIY+Got9iMw+DaZw+LAkadreS+b4lEU34EvQJR/zD1+iuQN/95+RliJxVFLTWex8nuC
	nmSEySmTjsnJ9RNpeF/GZvNAnKDRsuIPXHi2sKBJiMKhBN2z2+V0zQR5SRFqFj0sqePHXfppKvV
	EZ/t1LpoBg3hQoYC8Z1nNJ6WUAuh0Q2miGGA=
X-Received: by 2002:a17:902:c950:b0:2f7:3a18:284c with SMTP id d9443c01a7336-2f77236e32cmr3731795ad.37.1797904398653;
        Mon, 21 Dec 2026 17:53:18 -0800 (PST)
Received: from wak.c.googlers.com.com (115.163.82.34.bc.googleusercontent.com. [34.82.163.115])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a50f66asm56603135ad.45.2026.12.21.17.53.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 17:53:18 -0800 (PST)
From: "William A. Kennington III" <william@wkennington.com>
To: Andrew Jeffery <andrew@codeconstruct.com.au>,
	Avi Fishman <avifishman70@gmail.com>,
	Tomer Maimon <tmaimon77@gmail.com>,
	Tali Perry <tali.perry1@gmail.com>,
	Russell King <linux@armlinux.org.uk>
Cc: Patrick Venture <venture@google.com>,
	Nancy Yuen <yuenn@google.com>,
	Benjamin Fair <benjaminfair@google.com>,
	openbmc@lists.ozlabs.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH RESEND v4] ARM: npcm: Add CPU hotplug callbacks for kexec support
Date: Tue, 22 Dec 2026 01:53:16 +0000
Message-ID: <20261222015316.1546428-1-william@wkennington.com>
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

kexec_load() fails with -EINVAL on NPCM7xx because the platform does not
provide the CPU hotplug callbacks that machine_kexec_prepare() requires
on SMP systems. Even crash dumps (kexec -p for kdump) go through
machine_kexec_prepare(), and a normal reboot loses the crashed kernel's
memory state instead of letting a crash kernel save a vmcore. Add the
CPU hotplug callbacks so kdump and kexec work on NPCM7xx.

The NPCM7xx cannot reset or power down a single core, so hand an offlined
core back to the boot ROM instead of leaving it in a WFI loop in kernel
text. The dying core switches to a static stack, takes the identity
mapping, disables caches and branch prediction, flushes L1, leaves
coherency, turns the MMU off and jumps to the reset vector in the ROM.
The ROM then parks it as it does after a real reset, overwriting SCRPAD
and waiting in WFE for npcm7xx_smp_boot_secondary(). The core can
therefore be brought back online, and it no longer executes from RAM that
a kexec'd kernel is free to overwrite.

cpu_kill() waits for the ROM to overwrite the kernel entry point left in
SCRPAD before reporting the core dead.

Map the GCR once in smp_prepare_cpus() since it is now also needed after
init.

Tested on an NPCM730 board running Linux 7.3.6:
- CPU1 offline/online: 20 cycles before kexec and 50 cycles after kexec
  with 0 failures (SCRPAD transitioned to the boot ROM parking address
  0xffff0218 on each offline).
- SMP kexec: kexec -l / kexec -e into the same 7.3.6 kernel booted with
  both CPUs online and passed 50 subsequent CPU1 offline/online cycles.
- kdump: kexec -p followed by a sysrq panic booted the crash kernel and
  captured a vmcore cleanly.

Reviewed-by: Tomer Maimon <tmaimon77@gmail.com>
Signed-off-by: William A. Kennington III <william@wkennington.com>
---
Resending v4 unchanged: the original Dec 8 mail was sent before
SPF/DKIM/DMARC records were published for wkennington.com, causing
DMARC/SPF delivery failures to Gmail recipients.
Link to original v4: https://lore.kernel.org/r/20261208173121.3432396-1-william@wkennington.com

Changes in v4:
- Document the kdump motivation and NPCM730 test results in the commit message.
- Pick up Tomer's Reviewed-by.
- Link to v3: https://lore.kernel.org/r/20261128095254.358131-1-william@wkennington.com

Changes in v3:
- Park offlined secondary cores back in the boot ROM reset vector instead of a
  WFI loop in kernel text so cores can be re-onlined and do not execute from
  RAM across kexec.
- Poll GCR SCRPAD in cpu_kill() until the ROM overwrites the kernel entry
  point, and map GCR once in smp_prepare_cpus().
- Drop Tomer's Reviewed-by due to the implementation rewrite.
- Link to v2: https://lore.kernel.org/r/20231102101009.15104-1-william@wkennington.com

Changes in v2:
- Fix NPCM7xx/NPCN8xx typo in the commit message.

 arch/arm/mach-npcm/headsmp.S |  38 ++++++++++++
 arch/arm/mach-npcm/platsmp.c | 109 ++++++++++++++++++++++++++++-------
 2 files changed, 127 insertions(+), 20 deletions(-)

diff --git a/arch/arm/mach-npcm/headsmp.S b/arch/arm/mach-npcm/headsmp.S
index 84d2b6daaf0b7..1718b70b7e1d2 100644
--- a/arch/arm/mach-npcm/headsmp.S
+++ b/arch/arm/mach-npcm/headsmp.S
@@ -5,6 +5,7 @@
 #include <linux/linkage.h>
 #include <linux/init.h>
 #include <asm/assembler.h>
+#include <asm/cp15.h>
 
 .arch armv7-a
 
@@ -17,3 +18,40 @@ ENTRY(npcm7xx_secondary_startup)
 
 	b	secondary_startup
 ENDPROC(npcm7xx_secondary_startup)
+
+#ifdef CONFIG_HOTPLUG_CPU
+/*
+ * void npcm7xx_cpu_park(unsigned long phys_reset, unsigned long rom_addr)
+ *
+ * Exit cache coherency and jump back to the boot ROM reset vector via
+ * cpu_reset() in the identity mapping.  Must be called after
+ * setup_mm_for_reboot() with IRQs and FIQs disabled, and must not access
+ * memory or the stack once SCTLR.C is cleared.
+ */
+ENTRY(npcm7xx_cpu_park)
+	mov	r7, r0
+	mov	r8, r1
+
+	mrc	p15, 0, r0, c1, c0, 0
+	bic	r0, r0, #(CR_I | CR_Z)
+	bic	r0, r0, #(CR_C | CR_A)
+	mcr	p15, 0, r0, c1, c0, 0
+	isb
+
+	bl	v7_flush_dcache_louis
+
+	mrc	p15, 0, r0, c1, c0, 1
+	bic	r0, r0, #(1 << 6)		@ clear ACTLR.SMP
+	mcr	p15, 0, r0, c1, c0, 1
+
+	mov	r0, #0
+	mcr	p15, 0, r0, c7, c5, 0		@ ICIALLU
+	mcr	p15, 0, r0, c7, c5, 6		@ BPIALL
+	dsb
+	isb
+
+	mov	r0, r8
+	mov	r1, #0
+	bx	r7
+ENDPROC(npcm7xx_cpu_park)
+#endif
diff --git a/arch/arm/mach-npcm/platsmp.c b/arch/arm/mach-npcm/platsmp.c
index 4c1fc9983746c..6055d44075acd 100644
--- a/arch/arm/mach-npcm/platsmp.c
+++ b/arch/arm/mach-npcm/platsmp.c
@@ -7,37 +7,35 @@
 #include <linux/delay.h>
 #include <linux/smp.h>
 #include <linux/io.h>
+#include <linux/iopoll.h>
 #include <linux/of.h>
 #include <linux/of_address.h>
 #include <asm/cacheflush.h>
+#include <asm/idmap.h>
+#include <asm/irqflags.h>
+#include <asm/proc-fns.h>
 #include <asm/smp.h>
 #include <asm/smp_plat.h>
 #include <asm/smp_scu.h>
 
 #define NPCM7XX_SCRPAD_REG 0x13c
 
+/* The boot ROM is mapped at the high vectors and holds the reset vector. */
+#define NPCM7XX_ROM_RESET_VECTOR 0xffff0000
+
 extern void npcm7xx_secondary_startup(void);
+#ifdef CONFIG_HOTPLUG_CPU
+extern void __noreturn npcm7xx_cpu_park(unsigned long phys_reset,
+					unsigned long rom_addr);
+#endif
+
+static void __iomem *gcr_base;
 
 static int npcm7xx_smp_boot_secondary(unsigned int cpu,
 				      struct task_struct *idle)
 {
-	struct device_node *gcr_np;
-	void __iomem *gcr_base;
-	int ret = 0;
-
-	gcr_np = of_find_compatible_node(NULL, NULL, "nuvoton,npcm750-gcr");
-	if (!gcr_np) {
-		pr_err("no gcr device node\n");
-		ret = -ENODEV;
-		goto out;
-	}
-	gcr_base = of_iomap(gcr_np, 0);
-	of_node_put(gcr_np);
-	if (!gcr_base) {
-		pr_err("could not iomap gcr");
-		ret = -ENOMEM;
-		goto out;
-	}
+	if (!gcr_base)
+		return -ENODEV;
 
 	/* give boot ROM kernel start address. */
 	iowrite32(__pa_symbol(npcm7xx_secondary_startup), gcr_base +
@@ -45,13 +43,12 @@ static int npcm7xx_smp_boot_secondary(unsigned int cpu,
 	/* make sure the previous write is seen by all observers. */
 	dsb_sev();
 
-	iounmap(gcr_base);
-out:
-	return ret;
+	return 0;
 }
 
 static void __init npcm7xx_smp_prepare_cpus(unsigned int max_cpus)
 {
+	struct device_node *gcr_np;
 	struct device_node *scu_np;
 	void __iomem *scu_base;
 
@@ -70,11 +67,83 @@ static void __init npcm7xx_smp_prepare_cpus(unsigned int max_cpus)
 	scu_enable(scu_base);
 
 	iounmap(scu_base);
+
+	gcr_np = of_find_compatible_node(NULL, NULL, "nuvoton,npcm750-gcr");
+	if (!gcr_np) {
+		pr_err("no gcr device node\n");
+		return;
+	}
+	gcr_base = of_iomap(gcr_np, 0);
+	of_node_put(gcr_np);
+	if (!gcr_base)
+		pr_err("could not iomap gcr\n");
+}
+
+#ifdef CONFIG_HOTPLUG_CPU
+/*
+ * The dying CPU moves to this stack before it takes the identity mapping,
+ * because its vmapped idle stack is not guaranteed to be mapped there. One
+ * stack is enough: CPU hotplug is serialised and npcm7xx_cpu_kill() waits
+ * for the CPU to leave the kernel.
+ */
+static u64 npcm7xx_cpu_die_stack[64];
+
+/*
+ * The SoC cannot reset or power down a single core, so hand the core back
+ * to the boot ROM instead. Entered through the reset vector with the MMU
+ * and caches off, the ROM parks a secondary core the same way it does
+ * after a real reset: it overwrites SCRPAD and waits in WFE for
+ * npcm7xx_smp_boot_secondary(). The core no longer executes from RAM.
+ */
+static void __noreturn npcm7xx_cpu_reset(void)
+{
+	unsigned long phys_reset = virt_to_idmap(cpu_reset);
+
+	setup_mm_for_reboot();
+	npcm7xx_cpu_park(phys_reset, NPCM7XX_ROM_RESET_VECTOR);
+}
+
+static void npcm7xx_cpu_die(unsigned int cpu)
+{
+	u64 *stack = npcm7xx_cpu_die_stack +
+		     ARRAY_SIZE(npcm7xx_cpu_die_stack);
+
+	local_fiq_disable();
+
+	asm volatile("mov\tsp, %0\n\t"
+		     "mov\tfp, #0\n\t"
+		     "bx\t%1"
+		     :
+		     : "r" (stack), "r" (npcm7xx_cpu_reset)
+		     : "memory");
+
+	unreachable();
+}
+
+static int npcm7xx_cpu_kill(unsigned int cpu)
+{
+	u32 val;
+
+	if (!gcr_base)
+		return 0;
+
+	/*
+	 * The boot ROM overwrites the kernel entry point left in SCRPAD once
+	 * the core is parked, so wait for that before declaring it dead.
+	 */
+	return !readl_poll_timeout(gcr_base + NPCM7XX_SCRPAD_REG, val,
+				   val != __pa_symbol(npcm7xx_secondary_startup),
+				   100, 100 * USEC_PER_MSEC);
 }
+#endif
 
 static struct smp_operations npcm7xx_smp_ops __initdata = {
 	.smp_prepare_cpus = npcm7xx_smp_prepare_cpus,
 	.smp_boot_secondary = npcm7xx_smp_boot_secondary,
+#ifdef CONFIG_HOTPLUG_CPU
+	.cpu_die = npcm7xx_cpu_die,
+	.cpu_kill = npcm7xx_cpu_kill,
+#endif
 };
 
 CPU_METHOD_OF_DECLARE(npcm7xx_smp, "nuvoton,npcm750-smp", &npcm7xx_smp_ops);

