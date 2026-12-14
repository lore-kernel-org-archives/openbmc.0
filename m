Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FB366089085
	for <openbmc@archiver.kernel.org>; Mon, 14 Dec 2026 09:08:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LTYeng55
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jnvTs6WkJz3c8W;
	Mon, 14 Dec 2026 20:08:01 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=172.234.252.31
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797239280;
	cv=none; b=PT2yDlPPJ//koF47LWnjcM94LXP90YbZBO8DPCyjxCQJMZUZTdolvDRgSo6NaS2Ef/JMUcbkYG+gAkzFG7MQIig+68K1fuhgw7S3BIIFsJcuIGkI4UqI8taBkPJZbGi+9YhZveM5Uv4uZh+DF9JCZur/m0B2b6ZQTxPE8ICWI1cmCekhBGj9PIs4aBn5rbshD2B0M/P7TIkkhRPtVKAFGgJkIj/xH9d1GmczveL+VChGG6Z3Rg8j6KMLDzzmn9wbnF1+sHCNMsZfxaWGCZmIBuJjOALlOjpcw0qTteYiTmsFkVVRM/D8mgXuETbMO8Wmqndh9ijNeH6WhEROdgk3PA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797239280; c=relaxed/relaxed;
	bh=9FlaywQ/yhp3SJ+JOdqxxGC0mJJHmxEPQchFe75oRaE=;
	h=Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To; b=ZZwRfeIHwPF9R7vBEChvg6X4cOEK3N32n2X8xypADX3bh5lPTz/EJIiDQHKGh9hHkbqZ0k4vw5HXRrdg4hHmrjFSS7BQlg9byZHFYvZ9QuNvgWpAXyWzQO4Y48FvrIsm+QAiQkhNAWI5qIKdp05aqd9orlDtHLvKUKekaFEWQ7BE2AiazoBU9sqm0ZmdAik5un1gg8odBKYBd76nnXAz60az8wxbzqM+CWIpkcU+Wh7EOJdQ2/j76ChTsHyZvzqn+J4Vd97Vx+CLKtl2gBCI9qr1TSNkV5fYt69OGzw8wS5IAK9tAdtx5tKHlpbDzDo6GAVVJSB2tDfDNKv4s59t1A==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LTYeng55; dkim-atps=neutral; spf=pass (client-ip=172.234.252.31; helo=sea.source.kernel.org; envelope-from=krzk@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LTYeng55;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=172.234.252.31; helo=sea.source.kernel.org; envelope-from=krzk@kernel.org; receiver=lists.ozlabs.org)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jnvTq4b5mz2y7p
	for <openbmc@lists.ozlabs.org>; Mon, 14 Dec 2026 20:07:59 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id C396D41139;
	Mon, 14 Dec 2026 09:07:56 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0C1691F01576;
	Mon, 14 Dec 2026 09:07:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797239276;
	bh=9FlaywQ/yhp3SJ+JOdqxxGC0mJJHmxEPQchFe75oRaE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=LTYeng55vQPgy0iL57nWtAo7JzLz4KwAyx3rTEiC9MFrpOZpIOJzHt9Zv/VpX+3po
	 BS7Y+8narrgFki3mbmBZI+XhVon5yHHdlKVxPyNSjpzPOgucWyQaZUV2AftjXXPVs4
	 Riyly0gXicEvd6E7PkOWYvRfOUviehZfIqv5hax6fpQNQ60VXPzMN66AmYrxOB0HP5
	 H4IR8qwbPFyoN3ucSXSNdySKwYIXyffXe6ajyN+AE9KFtl3fGsG0e7mwYAWIMlb3OO
	 llVVhFFql50gaO29Jk1Ilw4ulpyGMaZkNTmRYnCxJnenjwk0cfw2P4DlVjYQhW9/gB
	 AfTKJTHe+i98Q==
Date: Mon, 14 Dec 2026 10:07:54 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: Benjamin Fair <benjaminfair@google.com>, 
	Andrew Jeffery <andrew@codeconstruct.com.au>, Avi Fishman <avifishman70@gmail.com>, 
	Tomer Maimon <tmaimon77@gmail.com>, Tali Perry <tali.perry1@gmail.com>, linux-kernel@vger.kernel.org, 
	linux-iio@vger.kernel.org, Nuno =?utf-8?B?U8Oh?= <nuno.sa@analog.com>, 
	Patrick Venture <venture@google.com>, Jonathan Cameron <jic23@kernel.org>, openbmc@lists.ozlabs.org, 
	stable@vger.kernel.org, Nancy Yuen <yuenn@google.com>, Andy Shevchenko <andy@kernel.org>, 
	David Lechner <dlechner@baylibre.com>
Subject: Re: [PATCH] iio: adc: npcm: initialize the wait queue before
 requesting the IRQ
Message-ID: <20261214-armored-tarantula-of-contentment-fc3779@quoll>
References: <20261212034854.2883955-1-yuanfuxie@stu.pku.edu.cn>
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
Content-Disposition: inline
In-Reply-To: <20261212034854.2883955-1-yuanfuxie@stu.pku.edu.cn>
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Sat, 12 Dec 2026 11:48:53 +0800, Yuanfu Xie wrote:
> npcm_adc_probe() registers npcm_adc_isr with devm_request_irq() at
> drivers/iio/adc/npcm_adc.c:249, but initializes info->wq with
> init_waitqueue_head() only at :278.  info comes from
> devm_iio_device_alloc(), which zeroes it, so throughout that window
> info->wq is an all-zero wait_queue_head.
> 
> The interrupt line is live as soon as devm_request_irq() returns, and the
> window also contains calls that can sleep (devm_regulator_get_optional(),
> regulator_enable()).  Before :249 the only access to NPCM_ADCCON is the
> ioread32() at :240, which computes the sample rate; the first writes are
> the REFSEL updates at :263/:274, still after the request, and they leave
> the other bits as they are.  ADC_EN and INT_EN are written only at
> :281-:284, after :278.  An interrupt from the controller in this window
> therefore needs the ADC and its interrupt to be enabled already, for
> instance by firmware or the bootloader.
> 
> If NPCM_ADCCON_ADC_INT_ST is set in NPCM_ADCCON when npcm_adc_isr() runs
> there, npcm_adc_isr() takes the branch at :106 and calls
> wake_up_interruptible(&info->wq) at :108.  __wake_up_common() then walks
> wq_head->head, whose next pointer is still NULL, and follows the
> resulting pointer in interrupt context.
> 
> A trimmed report from an x86_64 KASAN build, with the unmodified driver
> and an interrupt injected right after devm_request_irq() returned:
> 
>  BUG: KASAN: null-ptr-deref in __wake_up_common+0x5f/0x140
>  Read of size 8 at addr 0000000000000000 by task repro/87
>  CPU: 1 UID: 0 PID: 87 Comm: repro Tainted: G           O        7.4.0-rc6 #2 PREEMPT(lazy)
>  Call Trace:
>   <IRQ>
>   __wake_up_common+0x5f/0x140
>   __wake_up+0x36/0x60
>   npcm_adc_isr+0x77/0x90 [npcm_adc]
>   __handle_irq_event_percpu+0x115/0x430
>   handle_simple_irq+0xdf/0x100
>   irq_sim_handle_irq+0x165/0x170
>   </IRQ>
>  RIP: 0010:__wake_up_common+0x5f/0x140
>  RBP: 0000000000000000 R08: 0000000000000001 R09: fffffbfff0c48714
>  CR2: 0000000000000000 CR3: 000000000a36f005 CR4: 0000000000770ef0
>  Kernel panic - not syncing: Fatal exception in interrupt
> 
> Move init_waitqueue_head() above platform_get_irq(), so the wait queue is
> usable before the handler can run.  The error paths below that point do
> not change: init_waitqueue_head() initializes a field of the already
> allocated info and takes no resource, so no failure exit needs a matching
> undo.
> 
> Fixes: 9bf85fbc9d8f ("iio: adc: add NPCM ADC driver")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> ---
> 
> Tested in a QEMU guest on Linux 7.4-rc6 with KASAN and lockdep.  The
> npcm_adc module was built from the unmodified source; a test module
> provided the device tree node, the clock and reset providers, an irq_sim
> interrupt controller and a RAM page as the register block, preset
> NPCM_ADCCON_ADC_INT_ST, and injected interrupts while a kretprobe held the
> probe for 1500 ms after devm_request_irq().  The report above appeared in 3/3
> runs.  With this patch applied, the same injection in the same window and
> again after the window produced no report and the probe completed, in 2/2
> runs.  checkpatch --strict is clean.  The patch applies to master
> b3b75d4f18c4, where the order is unchanged.
> 
> A reproducer is available privately on request.
> 
>  drivers/iio/adc/npcm_adc.c | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)
> 

You sent multiple independent patches, to multiple independent
subsystems. The amount of these patches clearly suggest this was
AI generated and most likely not tested.

More importantly, you sent all this work without properly organizing
relevant patches into patchsets. This makes reviewing difficult
and might cause multiple reviewers to address the same issue.
Replying to the entire set is impossible and requires handling each
patch independently, instead of applying or discarding the set.
Maintainers also won't see the bigger picture of your work. Quite
worrying.

Please read kernel documentation BEFORE posting more work. It will
explain you how to identify subsystems, how to organize your work per
subsystem (so a patchset grouping multiple patches with a short cover
letter), how to document the issue discovery method and what was
or was not tested.

It looks like you are doing the same approach as infamous last try from vulab.
To remind: some maintainers marked everything from vulab as spam. Lesson to
learn for you (my expectation was that you should NOT repeat known and obvious
mistakes, but clearly doing any homework before posting thousands of emails is
too much to ask).

Best regards,
Krzysztof





