Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6726D606A322
	for <openbmc@archiver.kernel.org>; Thu,  3 Dec 2026 18:17:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X4DllOx1
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jgNCK74Zhz2xlq;
	Fri, 04 Dec 2026 05:17:49 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=pass smtp.remote-ip="2a00:1450:4864:20::62d" arc.chain=google.com
ARC-Seal: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796321869;
	cv=pass; b=h5sKwJF/r2vjEvvo3YDv3C/6ZFZqH98kaSWSCQnqf5zOzwoQnnR3QfNr3InBNb7mfRwVnoClx52ShXeD13YLbQ/lgQCM92qNUUUyHtPrjoolhQn105PZhjcV7gcQz9WrUcz6BqL0MtSkobWHEM2WGyl+kmtYWkpTR9ECbPlADIpmV9AzjSWFSmahTTdZraDAfdOgOTUslOWomqK/fY7g//kPFVifS8/ypuUC3NlopGXffa9uPdSCIXcQDhLWZvs0rw9uxXGcZWj15NwQeEXhnA4lCn0UKLtHd+oRUYnovRH0WHPYqGHnkMA8VByNP+TVspy3XAc6rC35bJ5DIq/caQ==
ARC-Message-Signature: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796321869; c=relaxed/relaxed;
	bh=KD0bR8F05Sy5rUZpxe2eCR86JS1O0/STzVAiKDuJmJc=;
	h=MIME-Version:References:In-Reply-To:From:Date:Message-ID:Subject:
	 To:Cc:Content-Type; b=VI+TMooTz978B/GOzosyKq7kpP+r1RZmHj4pw44y2QtZp9GmUcyhJq22lfXutRIHQ92AYBTaG0WvZ3NkNDIJUj3pWD6JkOnNryLZtB+IB6tmJm3GxutvNHzarQGUfSaRrYIjgBNUDqGAGm5hL5GDxkALD+mGN2KFVTA835U4ixvjzBxRVUJOSdZBWbUI8lDdYueai5CkDuTI6nICz+2uGGooC56vNTF2alQU83eu7vToHxUWLkFYQEb4QkaXeTnRP/VfOKmkQkIYtCgK6D2h5ygxhWhYdminjd+pS8WaIteEctyTir1g7SUO4AXc/DrcYts4dfz4tdp6mgNnkOlspQ==
ARC-Authentication-Results: i=2; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X4DllOx1; dkim-atps=neutral; spf=pass (client-ip=2a00:1450:4864:20::62d; helo=mail-ej1-x62d.google.com; envelope-from=tmaimon77@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X4DllOx1;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2a00:1450:4864:20::62d; helo=mail-ej1-x62d.google.com; envelope-from=tmaimon77@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-ej1-x62d.google.com (mail-ej1-x62d.google.com [IPv6:2a00:1450:4864:20::62d])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jgNCH4zXfz2xLs
	for <openbmc@lists.ozlabs.org>; Fri, 04 Dec 2026 05:17:46 +1100 (AEDT)
Received: by mail-ej1-x62d.google.com with SMTP id a640c23a62f3a-c51a14bd405so21568566b.2
        for <openbmc@lists.ozlabs.org>; Thu, 03 Dec 2026 10:17:46 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796321863; cv=none;
        d=google.com; s=arc-20260327;
        b=lOmkSdjqne7b3OO9w7kj0t3bFC8KEm2kqHDv2Ds3Jq3i2NI2800+6wIn/XBnB2Tjsf
         ydZi3JnQ1xYm/VSe7O71sb49BtF9onJ62BWoWDlOewJqW1yjUdS5rVCbrF7Ysx/CGkGG
         ozO3CmN2p/2bQRQ4v6W3/JvrXP7AEpQlQUNCG9O3Y4J+rhitKQl0jNeRo0dx7UzYM6VT
         42oVSlyy8T/09bWxM5MmQrJ7rUqUAID118qk5AKYs9ZxS3UplPRUrZh2h7U4rV6J292s
         6zMr10MqPOIulfIME7vzirFMPQl1Us9UhPRaPW2SBveqPeV8y0V3HrgQsI8KYK7+JW1g
         GpnQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=KD0bR8F05Sy5rUZpxe2eCR86JS1O0/STzVAiKDuJmJc=;
        fh=i7KvA4GkzjtuKxNE6GxQ+a+yIPkeqfXPM8paYscLuf8=;
        b=o5GQD5UQ9SpNXF7CNAD/g84EmjXRfUi9jvcsGychyUiD9LgCb2A+mMz8Wvp8ZOwUkh
         0L+UZ+E8n+orue7zxFYCCES6e8ydu361E1FZpSEumZ93H28ApZ+wwtCLxsbWoZ0HqOQf
         yZJ9EDyInzwY3MZs0QGmzVvyLF4TWfodfWKMm+rwkt41SBfNCYAxVf1YX6LKaGCAmYpr
         hjtgkR9QcLWXTDHl78UWFg/viGRDTnWqtM9WgNeY+6GrsLLrC4Zs4322m/HA+y5fSuwo
         M9/hLYQ5zFrcn6gomi/7C2Q+H6sdAGRrXirEsXqWR7l4upDO88XTk/0lE0/7RZXmBNiX
         Q3GA==;
        darn=lists.ozlabs.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796321863; x=1796926663; darn=lists.ozlabs.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KD0bR8F05Sy5rUZpxe2eCR86JS1O0/STzVAiKDuJmJc=;
        b=X4DllOx1s3YEHkkIRb9+7YQngW7TtGD7xeB2QLIVlxO1GFV+8xFmigBdlc8JuWTlz1
         EjNkxtqfhhc7bu8ywEAH2AEsygUVIzbSckJHfcbrOAB77JTMdY+C+IpgOh31uLvRzb65
         QndUsw0ZFe7zDVZtzTQXSBoVmm3zsKbeshjRI/OxQAV2x6zhjA31ruhbP6Da3L0uIGwm
         LiNxJ+pEEOfYVm7rmtD13JhsmoOJxazv8RpfKvtqTNzTxzVqweYB2/n24XoPFyEWoQMk
         fRBKNbeaAGeT57ryF2gu20CELVhoXxKQ+Uzd6RqIMIQOslrfJ58HlHNx8GYB8sbn2Wal
         1R3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796321863; x=1796926663;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=KD0bR8F05Sy5rUZpxe2eCR86JS1O0/STzVAiKDuJmJc=;
        b=OxNqplQEaiUf6IoMQVyQ/rPiUwdoc/zQ6PtraGixfKlci0m3BQNnulMkxu+iZI9ouK
         5MNxHYWg4hx/4eNvYrHk6t4Q5El7gH7adM4NZ+FI7dvjCdbICcwel49s4i3Z/80qxrR9
         r6iPDLsJlT6wpUsRT6aPgbjZPty0K7W6GaaBLtDrG9/9PicqIp/Zk+nGjFOP3kcF6GZE
         2TWcmUQkmmmUIUeiPcyvMxgEcET1kVD1kmOWE2PuQrf5xgdrvs2sAfBiy/wZXszr29Mu
         lGyHjDqzPIFxBwGgO4ghQTbUc6kU5YplUhiMoruKwa6jTLjeLfD3tVfqj6XIXd3ZTB7k
         bh6g==
X-Forwarded-Encrypted: i=1; AL+hErFZiOQbWHWnf86+nVUDsMNC/5EmUOurVXbEAHq0XnG1KFopMr4DULOEwQxv/66y7Aoz7IGI1sIa@lists.ozlabs.org
X-Gm-Message-State: APuU4Z+/Sj3kvJiy8aD7jCpvKlTffI2kh8hHF8suSGsSbtoMzWyo9c0+
	SDIaRqVtmH6zckjkQOXrkLJFfkIK/twjCFpnOLWu1x2EktJEJi9h2Rt+AdTUAyt2ShfA8JLlZD1
	lQzjGClOy1DXbTlUtD3abJWDnfI6rOuI=
X-Gm-Gg: AZFdTZcKnyQyVOJXIptLEN9BgfAOXvLZ/URyrEPEvIu+lzd53XiRvD9D4b13vAR1gwe
	VnHkF6JsHevQutwDkI3NKZQ1w+zlqIC9ssl7OcMofQzblpwOc+DVXfLKnTN3kgj+iixR+AhGXmm
	o+nq1P2GQGb8zTFhCrf5rwrCUb9BQB/iSCCAKRQnXb581UFxqN15udFhXAgwT6Sf/R+Ufs+qQ1U
	O7alGKC/66jwxJhbvKvlqVWVEaWn4l39OCW1Z+IWJG0JsOaJGirXYwNV1nKYcL3qZRCgv2dMktV
	NfYEQ4LRMDsNvdMmuvkJNj3efdyMBFvMZzVqt8Betb+C9Od57MMU7A9knf5PIfit2nPP69Eu5ym
	Sg7jd2bSYWVCY3viLdcurFXPoi8+H/SnaJlqYAA==
X-Received: by 2002:a17:907:9348:b0:c52:5c23:4840 with SMTP id
 a640c23a62f3a-c525c23487bmr18475666b.49.1796321862483; Thu, 03 Dec 2026
 10:17:42 -0800 (PST)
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
References: <20261128095254.358131-1-william@wkennington.com>
In-Reply-To: <20261128095254.358131-1-william@wkennington.com>
From: Tomer Maimon <tmaimon77@gmail.com>
Date: Thu, 3 Dec 2026 20:17:31 +0200
X-Gm-Features: Aa3M54rLo2BUUgIUcJ9seSnotvrdG6rXyFTxxCyrBiKQGH5S_ctVLu8u3RNe8yQ
Message-ID: <CAP6Zq1hd+6c+Nvn6jO25G+oarp=b0PFApcJi+fT3iLzWUVTiUg@mail.gmail.com>
Subject: Re: [PATCH v3] ARM: npcm: Add CPU hotplug callbacks for kexec support
To: "William A. Kennington III" <william@wkennington.com>
Cc: Andrew Jeffery <andrew@codeconstruct.com.au>, Avi Fishman <avifishman70@gmail.com>, 
	Tali Perry <tali.perry1@gmail.com>, Russell King <linux@armlinux.org.uk>, 
	Patrick Venture <venture@google.com>, Nancy Yuen <yuenn@google.com>, 
	Benjamin Fair <benjaminfair@google.com>, openbmc@lists.ozlabs.org, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-Spam-Status: No, score=-12.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi William,

Sorry for the late reply, and thanks for updating the patch.
What workflow are you looking to enable with kexec on NPCM7xx? It
would help to understand where a normal reboot isn't sufficient.
Have you tested repeated CPU1 offline/online cycles and a kexec into a
second kernel that successfully brings CPU1 online?

Thanks,

Tomer

On Sat, 28 Nov 2026 at 11:52, William A. Kennington III
<william@wkennington.com> wrote:
>
> kexec_load() fails with -EINVAL on NPCM7xx because the platform does not
> provide the CPU hotplug callbacks that machine_kexec_prepare() requires
> on SMP systems. Add them.
>
> The NPCM7xx cannot reset or power down a single core, so hand an offlined
> core back to the boot ROM instead of leaving it in a WFI loop in kernel
> text. The dying core switches to a static stack, takes the identity
> mapping, disables caches and branch prediction, flushes L1, leaves
> coherency, turns the MMU off and jumps to the reset vector in the ROM.
> The ROM then parks it as it does after a real reset, overwriting SCRPAD
> and waiting in WFE for npcm7xx_smp_boot_secondary(). The core can
> therefore be brought back online, and it no longer executes from RAM that
> a kexec'd kernel is free to overwrite.
>
> cpu_kill() waits for the ROM to overwrite the kernel entry point left in
> SCRPAD before reporting the core dead.
>
> Map the GCR once in smp_prepare_cpus() since it is now also needed after
> init.
>
> Signed-off-by: William A. Kennington III <william@wkennington.com>
> ---
> Changes in v3:
> - Park offlined secondary cores back in the boot ROM reset vector instead of a
>   WFI loop in kernel text so cores can be re-onlined and do not execute from
>   RAM across kexec.
> - Poll GCR SCRPAD in cpu_kill() until the ROM overwrites the kernel entry
>   point, and map GCR once in smp_prepare_cpus().
> - Drop Tomer's Reviewed-by due to the implementation rewrite.
> - Link to v2: https://lore.kernel.org/r/20231102101009.15104-1-william@wkennington.com
>
> Changes in v2:
> - Fix NPCM7xx/NPCN8xx typo in the commit message.
>
>  arch/arm/mach-npcm/headsmp.S |  38 ++++++++++++
>  arch/arm/mach-npcm/platsmp.c | 109 ++++++++++++++++++++++++++++-------
>  2 files changed, 127 insertions(+), 20 deletions(-)
>
> diff --git a/arch/arm/mach-npcm/headsmp.S b/arch/arm/mach-npcm/headsmp.S
> index 84d2b6daaf0b..1718b70b7e1d 100644
> --- a/arch/arm/mach-npcm/headsmp.S
> +++ b/arch/arm/mach-npcm/headsmp.S
> @@ -5,6 +5,7 @@
>  #include <linux/linkage.h>
>  #include <linux/init.h>
>  #include <asm/assembler.h>
> +#include <asm/cp15.h>
>
>  .arch armv7-a
>
> @@ -17,3 +18,40 @@ ENTRY(npcm7xx_secondary_startup)
>
>         b       secondary_startup
>  ENDPROC(npcm7xx_secondary_startup)
> +
> +#ifdef CONFIG_HOTPLUG_CPU
> +/*
> + * void npcm7xx_cpu_park(unsigned long phys_reset, unsigned long rom_addr)
> + *
> + * Exit cache coherency and jump back to the boot ROM reset vector via
> + * cpu_reset() in the identity mapping.  Must be called after
> + * setup_mm_for_reboot() with IRQs and FIQs disabled, and must not access
> + * memory or the stack once SCTLR.C is cleared.
> + */
> +ENTRY(npcm7xx_cpu_park)
> +       mov     r7, r0
> +       mov     r8, r1
> +
> +       mrc     p15, 0, r0, c1, c0, 0
> +       bic     r0, r0, #(CR_I | CR_Z)
> +       bic     r0, r0, #(CR_C | CR_A)
> +       mcr     p15, 0, r0, c1, c0, 0
> +       isb
> +
> +       bl      v7_flush_dcache_louis
> +
> +       mrc     p15, 0, r0, c1, c0, 1
> +       bic     r0, r0, #(1 << 6)               @ clear ACTLR.SMP
> +       mcr     p15, 0, r0, c1, c0, 1
> +
> +       mov     r0, #0
> +       mcr     p15, 0, r0, c7, c5, 0           @ ICIALLU
> +       mcr     p15, 0, r0, c7, c5, 6           @ BPIALL
> +       dsb
> +       isb
> +
> +       mov     r0, r8
> +       mov     r1, #0
> +       bx      r7
> +ENDPROC(npcm7xx_cpu_park)
> +#endif
> diff --git a/arch/arm/mach-npcm/platsmp.c b/arch/arm/mach-npcm/platsmp.c
> index 4c1fc9983746..6055d44075ac 100644
> --- a/arch/arm/mach-npcm/platsmp.c
> +++ b/arch/arm/mach-npcm/platsmp.c
> @@ -7,37 +7,35 @@
>  #include <linux/delay.h>
>  #include <linux/smp.h>
>  #include <linux/io.h>
> +#include <linux/iopoll.h>
>  #include <linux/of.h>
>  #include <linux/of_address.h>
>  #include <asm/cacheflush.h>
> +#include <asm/idmap.h>
> +#include <asm/irqflags.h>
> +#include <asm/proc-fns.h>
>  #include <asm/smp.h>
>  #include <asm/smp_plat.h>
>  #include <asm/smp_scu.h>
>
>  #define NPCM7XX_SCRPAD_REG 0x13c
>
> +/* The boot ROM is mapped at the high vectors and holds the reset vector. */
> +#define NPCM7XX_ROM_RESET_VECTOR 0xffff0000
> +
>  extern void npcm7xx_secondary_startup(void);
> +#ifdef CONFIG_HOTPLUG_CPU
> +extern void __noreturn npcm7xx_cpu_park(unsigned long phys_reset,
> +                                       unsigned long rom_addr);
> +#endif
> +
> +static void __iomem *gcr_base;
>
>  static int npcm7xx_smp_boot_secondary(unsigned int cpu,
>                                       struct task_struct *idle)
>  {
> -       struct device_node *gcr_np;
> -       void __iomem *gcr_base;
> -       int ret = 0;
> -
> -       gcr_np = of_find_compatible_node(NULL, NULL, "nuvoton,npcm750-gcr");
> -       if (!gcr_np) {
> -               pr_err("no gcr device node\n");
> -               ret = -ENODEV;
> -               goto out;
> -       }
> -       gcr_base = of_iomap(gcr_np, 0);
> -       of_node_put(gcr_np);
> -       if (!gcr_base) {
> -               pr_err("could not iomap gcr");
> -               ret = -ENOMEM;
> -               goto out;
> -       }
> +       if (!gcr_base)
> +               return -ENODEV;
>
>         /* give boot ROM kernel start address. */
>         iowrite32(__pa_symbol(npcm7xx_secondary_startup), gcr_base +
> @@ -45,13 +43,12 @@ static int npcm7xx_smp_boot_secondary(unsigned int cpu,
>         /* make sure the previous write is seen by all observers. */
>         dsb_sev();
>
> -       iounmap(gcr_base);
> -out:
> -       return ret;
> +       return 0;
>  }
>
>  static void __init npcm7xx_smp_prepare_cpus(unsigned int max_cpus)
>  {
> +       struct device_node *gcr_np;
>         struct device_node *scu_np;
>         void __iomem *scu_base;
>
> @@ -70,11 +67,83 @@ static void __init npcm7xx_smp_prepare_cpus(unsigned int max_cpus)
>         scu_enable(scu_base);
>
>         iounmap(scu_base);
> +
> +       gcr_np = of_find_compatible_node(NULL, NULL, "nuvoton,npcm750-gcr");
> +       if (!gcr_np) {
> +               pr_err("no gcr device node\n");
> +               return;
> +       }
> +       gcr_base = of_iomap(gcr_np, 0);
> +       of_node_put(gcr_np);
> +       if (!gcr_base)
> +               pr_err("could not iomap gcr\n");
> +}
> +
> +#ifdef CONFIG_HOTPLUG_CPU
> +/*
> + * The dying CPU moves to this stack before it takes the identity mapping,
> + * because its vmapped idle stack is not guaranteed to be mapped there. One
> + * stack is enough: CPU hotplug is serialised and npcm7xx_cpu_kill() waits
> + * for the CPU to leave the kernel.
> + */
> +static u64 npcm7xx_cpu_die_stack[64];
> +
> +/*
> + * The SoC cannot reset or power down a single core, so hand the core back
> + * to the boot ROM instead. Entered through the reset vector with the MMU
> + * and caches off, the ROM parks a secondary core the same way it does
> + * after a real reset: it overwrites SCRPAD and waits in WFE for
> + * npcm7xx_smp_boot_secondary(). The core no longer executes from RAM.
> + */
> +static void __noreturn npcm7xx_cpu_reset(void)
> +{
> +       unsigned long phys_reset = virt_to_idmap(cpu_reset);
> +
> +       setup_mm_for_reboot();
> +       npcm7xx_cpu_park(phys_reset, NPCM7XX_ROM_RESET_VECTOR);
> +}
> +
> +static void npcm7xx_cpu_die(unsigned int cpu)
> +{
> +       u64 *stack = npcm7xx_cpu_die_stack +
> +                    ARRAY_SIZE(npcm7xx_cpu_die_stack);
> +
> +       local_fiq_disable();
> +
> +       asm volatile("mov\tsp, %0\n\t"
> +                    "mov\tfp, #0\n\t"
> +                    "bx\t%1"
> +                    :
> +                    : "r" (stack), "r" (npcm7xx_cpu_reset)
> +                    : "memory");
> +
> +       unreachable();
> +}
> +
> +static int npcm7xx_cpu_kill(unsigned int cpu)
> +{
> +       u32 val;
> +
> +       if (!gcr_base)
> +               return 0;
> +
> +       /*
> +        * The boot ROM overwrites the kernel entry point left in SCRPAD once
> +        * the core is parked, so wait for that before declaring it dead.
> +        */
> +       return !readl_poll_timeout(gcr_base + NPCM7XX_SCRPAD_REG, val,
> +                                  val != __pa_symbol(npcm7xx_secondary_startup),
> +                                  100, 100 * USEC_PER_MSEC);
>  }
> +#endif
>
>  static struct smp_operations npcm7xx_smp_ops __initdata = {
>         .smp_prepare_cpus = npcm7xx_smp_prepare_cpus,
>         .smp_boot_secondary = npcm7xx_smp_boot_secondary,
> +#ifdef CONFIG_HOTPLUG_CPU
> +       .cpu_die = npcm7xx_cpu_die,
> +       .cpu_kill = npcm7xx_cpu_kill,
> +#endif
>  };
>
>  CPU_METHOD_OF_DECLARE(npcm7xx_smp, "nuvoton,npcm750-smp", &npcm7xx_smp_ops);

