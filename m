Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C102A606A339
	for <openbmc@archiver.kernel.org>; Mon,  7 Dec 2026 15:27:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MkOXoAiG
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jjmDV1NW9z2yMn;
	Tue, 08 Dec 2026 02:27:06 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=pass smtp.remote-ip="2a00:1450:4864:20::636" arc.chain=google.com
ARC-Seal: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796657225;
	cv=pass; b=n3EfXmK4pVuzYuQJWZioSfQwYl+xcLM/q/HjCekEghRSc7cuPyLnIqlmjNnujKDYFjqoNcylfu5U0BzjIbr2/eLj4yVjZicow5Rt7h+50msRvfiSms5jcHt9iQ5raN4k/0ve/DXTPITPEjDAI4oiyuQbbOxRxPK5TPyvMTSFY1dOlWhvo5pW8K1ihiCU2DujF5paQ6ySHcrTPpN+aulDoiFMWN7YTiF11IvcLAk25PK+JudDC/yDX6DX++Ac+4Ned/FJkaY58E2PJRTyKCogvAScJ/iuQydviExIkB0mkuDwNre+dvFMFo8yFl4e8OrvRv/DCYAkrj7Uf50wcoI8xg==
ARC-Message-Signature: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796657225; c=relaxed/relaxed;
	bh=IAppJ7u+LOoNpTq8+f99VQou2ghuPMbNcf+m2V2JEyU=;
	h=MIME-Version:References:In-Reply-To:From:Date:Message-ID:Subject:
	 To:Cc:Content-Type; b=eJLE+zOmxYogpNJG3LUbXItxMgjPQ/dmx+lCwHZmSiiCx7b6LWt1CfEIFTupUsn2smI7XhXj9nF+44THA3amuvPipHMyhG+9DkYgztM01+C7jokir/HS5PbnKilp/wyLnW0ttvDBB9XUdyFXVApAi7LK6RhAiT6/6DzlcNdBYRz0CxC0AlohCBHNzlsZUZUtz2idLR7w00KdBC+8Wi0DSB2vOdlsgsw26eys1h+r9+2r10VK5dIJix/t1ERpSG3br5p1dOofvmsDwmpqv2PO6fahIpFTMYxlm6gl9pi2hodYLL1yEVjYJXYkiaVzqGQF5OjKKUG4ioeePKJVkOhMCA==
ARC-Authentication-Results: i=2; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MkOXoAiG; dkim-atps=neutral; spf=pass (client-ip=2a00:1450:4864:20::636; helo=mail-ej1-x636.google.com; envelope-from=tmaimon77@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MkOXoAiG;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2a00:1450:4864:20::636; helo=mail-ej1-x636.google.com; envelope-from=tmaimon77@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-ej1-x636.google.com (mail-ej1-x636.google.com [IPv6:2a00:1450:4864:20::636])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jjmDS20lmz2xLh
	for <openbmc@lists.ozlabs.org>; Tue, 08 Dec 2026 02:27:03 +1100 (AEDT)
Received: by mail-ej1-x636.google.com with SMTP id a640c23a62f3a-c525b413cceso559690966b.1
        for <openbmc@lists.ozlabs.org>; Mon, 07 Dec 2026 07:27:03 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796657220; cv=none;
        d=google.com; s=arc-20260327;
        b=sNrd9zGp1694aMyEcYONN19XMB5DFQ2jzsV8IT74o2lOeDy6sPKbHalAqlb3QTCH+Q
         uESzVY7IurR8CeDWuC+0yHJPbBx7x6g1hsc8O0IZc+MDJuOr77ZnVJxinQrl0b7IMhKb
         E0gYCif7vtS3cD/tk41ostxmBu3D+I+X/KqQ+Ru85+9kgRLdgTjTpnd62aMPuL7JiHG6
         FzwV1qQnd86tPUCbx+D6qA8rtNnE8/Sl6Uhvia3a0ePbOLf+LNqKwA8DZKuuzstyoNqB
         riILk4Gsp7h/r/o79aWezzZqp6X2nnMg9pf/ZnC0QTieYmKMlFWNPCP4N6GMq9Jbi7aO
         HI7A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=IAppJ7u+LOoNpTq8+f99VQou2ghuPMbNcf+m2V2JEyU=;
        fh=asJqcE908VvaAIOnpW3CVvtbLRk2bv8iD8Mfd+QXFts=;
        b=f4Ch9m0c5oyXpTIhsfYX4xhXDiM4/vCq0EXGFtPh8bkNNRtgxTMkjdI0sPOQHD16lr
         lNmXl6U94nHzDycQJGqtr3JeUvMeHEziEyGX0QBlk0bQ6um9FJXOceDqGNgEaBY705g9
         tjmZvdRwfeUYGDV+TtULJweeXh3929b7LLlPhXcK7Y36IekQ7NCejf1pPKhTDLY0Cya/
         oZZR7y/SDZDUfGU1E0tVoF6ItE6TaAxcJetHsQK4cG5Z5m8s1wwt3XvyJ+vNJW2i2K3d
         DG9LwXMtCxjOwndt52/kHXAeOcP+q+BXAPB77mIb2/qi2iZvcsOUy64Hu6KeEPTOOKvG
         CpvQ==;
        darn=lists.ozlabs.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796657220; x=1797262020; darn=lists.ozlabs.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IAppJ7u+LOoNpTq8+f99VQou2ghuPMbNcf+m2V2JEyU=;
        b=MkOXoAiG22Rlk1fViewQbg+Z0TgqHr+CigQj9287yFSa6sZ2P0sMeLGJUIBdCLTiVf
         7QqI2GpzxtYu/WI9cG3piLXFGfDY7PuQaud5Y0UrcOpEabmr83bPMZRIydtEchPjRhHc
         SXaRZX0VRtbveQ/I0Ob+uT5ooBkhK3mA2M/hKt1a4Mtgt66ULv+3Z0Cxlm/Nzw2nEG6e
         PxmXKJ6TlD1MIHsf9cOwr2esoUPB8FxYpvi+u9zZmwuQy5tGG4SN7HeXIbge3WCL7gSI
         H0cCGxn1qqji0GE5vpzUoLKgXJUYsvTxrmMD7YCl4a6UIr01C643UTdYx8WTWNKTnDbU
         rqGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796657220; x=1797262020;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=IAppJ7u+LOoNpTq8+f99VQou2ghuPMbNcf+m2V2JEyU=;
        b=HF8+MzGYiXXnDGrN7cJu1nGj4eNo+CA31hmBJN4N0sCEg6anxQL0Ta63YC9SEm+XN7
         LZmxDWNfidbzZsyy8YYsxEAGSz3p+T5c+m0iZTQ8vHCwsC3aoAUDDW/bag5Ynrihuu3c
         mBQAhi6Vdx/n76aBLnlYH4ZI4UAgbTKOXDrRvNopOy/D5kBhWKIhJjBzX2bkOljDTkFw
         Wp/odE19xGWv/UXuCROaHOFk5wqnwom6yeEJtLpahhxsMo8DGhEn0y4+/WpaW+u1OBNk
         I00d41uosgpZ990cfDijXg97aNMVD+F/zJzMzAuljcV8zAQukuoUuwtHUP8bysvvKJ6/
         TObg==
X-Forwarded-Encrypted: i=1; AL+hErE8DP5lwogn3tKQaUD1L/0FnvXW/uHDC/piEyzJ0wNXJknm1L7SVa9bCno/OTKVJREl9QkEjSOd@lists.ozlabs.org
X-Gm-Message-State: APuU4Z8b6y5ABZI1hxlDRfVdWrulCkZ+B+mbv4py0I0itvrjvVEFHNAt
	7VqeNUaezNpmrn4hJYbwmafCFy3sq6nN40TuK1tppPMn4oIXniGR2I7Z2AxO5uv8ycjx8RhhVeT
	UlEr8KhzLEmMAHrBmCpGSaKqWagYOdks=
X-Gm-Gg: AZFdTZeb+Iwrzp/hirZWJsfIfrINRWCnfRNsNidHULMmQ+hugwNEn6P7eGZZsyFLYGq
	Owws2Ert+0gWJW27uvkohu0w3kqUr52IAvTJfKRPGWLiqCD0zlidl4glV9Ts+LGAbCg3aKUhg32
	+EoMNHXrgsFRFCzr6ltWH1bOKcKnwrldxnYyVuf2W/nDsibwvy40bjVdxc1Ii+w/CLUZRF5B0k9
	0/7udOrD7IoOD8l8uvhWUkFgQzHQ9sZW7zMp5HZx6VmtQLbqbDmezy21fPY2WY2AKOSXUhWDnq4
	o6TqnS4K7VIG4d5bbA2nZAafGpCdrVXYKvQzBsEzbHzLBijUT9xxn1yttlNGblF1k3mxxkZeHWU
	c0d/zzTiWexBZQzMXG95ZPcO7RugaZL+Pfd2lCA/+JoTdnOWojNsjbTvJhAg=
X-Received: by 2002:a17:907:790b:b0:c41:960c:8c62 with SMTP id
 a640c23a62f3a-c52625b552amr683441366b.30.1796657219582; Mon, 07 Dec 2026
 07:26:59 -0800 (PST)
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
 <CAP6Zq1hd+6c+Nvn6jO25G+oarp=b0PFApcJi+fT3iLzWUVTiUg@mail.gmail.com> <20261204231358.3790643-1-william@wkennington.com>
In-Reply-To: <20261204231358.3790643-1-william@wkennington.com>
From: Tomer Maimon <tmaimon77@gmail.com>
Date: Mon, 7 Dec 2026 17:26:47 +0200
X-Gm-Features: Aa3M54qWX0BvWmhNrmk7jw0UzWCRbmL8iofe0VNsLiJG7TnQ248MnLfobqooAyw
Message-ID: <CAP6Zq1hPUQcZGuwqWm9Sz9rMAU3==yN6J7a+66=OVBcemFzd8w@mail.gmail.com>
Subject: Re: [PATCH v3] ARM: npcm: Add CPU hotplug callbacks for kexec support
To: "William A. Kennington III" <william@wkennington.com>
Cc: Andrew Jeffery <andrew@codeconstruct.com.au>, Avi Fishman <avifishman70@gmail.com>, 
	Tali Perry <tali.perry1@gmail.com>, Russell King <linux@armlinux.org.uk>, 
	Patrick Venture <venture@google.com>, Nancy Yuen <yuenn@google.com>, 
	Benjamin Fair <benjaminfair@google.com>, openbmc@lists.ozlabs.org, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-Spam-Status: No, score=-8.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi William,

Thanks for clarifying that kdump is the main use case and for testing
v3 on NPCM730.
Please include the kdump motivation and a short summary of those
results in the commit message.

Reviewed-by: Tomer Maimon <tmaimon77@gmail.com>

Best regards,
Tomer


On Sat, 5 Dec 2026 at 01:14, William A. Kennington III
<william@wkennington.com> wrote:
>
> On Thu, Dec 03, 2026 at 08:17:31PM +0200, Tomer Maimon wrote:
> > Hi William,
> >
> > Sorry for the late reply, and thanks for updating the patch.
> > What workflow are you looking to enable with kexec on NPCM7xx? It
> > would help to understand where a normal reboot isn't sufficient.
>
> The primary use case is kdump. Even for crash dumps, kexec -p goes
> through machine_kexec_prepare(), which fails with -EINVAL on SMP ARM
> platforms that do not implement CPU hotplug callbacks. A normal reboot
> loses the crashed kernel's memory state instead of letting a crash
> kernel boot and save a vmcore.
>
> We don't need regular kexec over a normal reboot in production; kdump is
> the real motivation. Rather than resending the old v2 WFI stub (which
> leaves CPU1 stuck in kernel text and breaks CPU hotplug and full kexec),
> it turned out to be straightforward to hand CPU1 back to the boot ROM
> and make full kexec and CPU hotplug work properly.
>
> > Have you tested repeated CPU1 offline/online cycles and a kexec into a
> > second kernel that successfully brings CPU1 online?
>
> Yes, I tested this v3 patch on an NPCM730 board running Linux 7.3.6:
>
> - CPU1 offline/online: 20 cycles before kexec and 50 cycles after kexec,
>   with 0 failures. On each offline, SCRPAD transitioned to the boot ROM
>   parking address (0xffff0218) and CPU1 came back online cleanly. (An
>   earlier revision of the ROM-parking path also passed 200 cycles under
>   load.)
> - SMP kexec: loaded the same 7.3.6 kernel with live /sys/firmware/fdt
>   and initrd via kexec -l and ran kexec -e. The second kernel booted
>   cleanly with both CPUs online ("smp: Brought up 1 node, 2 CPUs") and
>   then passed the 50 post-kexec CPU1 hotplug cycles.
> - kdump: loaded a crash kernel with kexec -p, triggered a panic via
>   sysrq, and captured a vmcore cleanly.
>
> Thanks,
> William

