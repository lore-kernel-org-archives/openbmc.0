Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1FCE606A31D
	for <openbmc@archiver.kernel.org>; Sun, 13 Dec 2026 22:48:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=QU839HPq
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jndkB2Fnxz3c4h;
	Mon, 14 Dec 2026 09:47:46 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=45.254.49.198
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797047649;
	cv=none; b=HP3287seuZOm8XBpnGr0V1rHmkGbFIeQwluCzG5RBZV/Byl+XiLhex1JN+mtqmQbuW8vSA091TNr9ZH+s1MZa1F53AtIokB1GMJj0hzcDrUgRQvea7YleIjXvkyTh5SL0ek6arxNZ4EFmcDMQQEJ7PJNVftyYjleonc5ro9AkQWN8sHccmUSoq/GxADjYZbyG6wyd09M0TZz6mfoTzQsjChY6l+fu3BG2hanJszgkLs3YfzztJo8XcBxULkh/UN3wK8HjntlsdeVnIbvSP6YZOGZKLYwev214zd6cV1oSAlQrmDNdY1Gl0Zy1JcKGb3SIZykHCUsY7jCaB/ZwfAoeA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797047649; c=relaxed/relaxed;
	bh=GMB7MaiPOgwRpuw8BkXy8MFdwbYjb9w5kGnYUHmm9Z0=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version; b=NRfhLe93xfSkD6Ec/Q5J1qskE8hL1pj/A6SnbAJeM1hjxxAeNhLukhBqFHKj7mSXFY4x4769fJppyK02rn1cJIzFKQlePzJ/1cra6dIFOyNNM5SG5Dt1Kyo/g77H0J0kAxxnCcknUSgvmdu/DzlLrX95nWep/sBbotxl0OF8BpEvMXJ0Lwj1cwIgpf9srfhQIHlG0Ust1Qd9x96YS2EHYjOMfMTT/VPhP03AqN3sdGntA/AzaeyReRfnOaW+LJz+VhrcKUXyxq+kVftCxjawzwC9jmg+pfS9PA8AcbaG8TpnpPqC3NYUCHFD5zZRUlGpj/PjeCUZEz7vJ0guoGhtWA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn; dkim=pass (1024-bit key; unprotected) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=QU839HPq; dkim-atps=neutral; spf=pass (client-ip=45.254.49.198; helo=mail-m49198.qiye.163.com; envelope-from=yuanfuxie@stu.pku.edu.cn; receiver=lists.ozlabs.org) smtp.mailfrom=stu.pku.edu.cn
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn
Authentication-Results: lists.ozlabs.org;
	dkim=pass (1024-bit key; unprotected) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=QU839HPq;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=stu.pku.edu.cn (client-ip=45.254.49.198; helo=mail-m49198.qiye.163.com; envelope-from=yuanfuxie@stu.pku.edu.cn; receiver=lists.ozlabs.org)
X-Greylist: delayed 306 seconds by postgrey-1.37 at boromir; Sat, 12 Dec 2026 14:54:07 AEDT
Received: from mail-m49198.qiye.163.com (mail-m49198.qiye.163.com [45.254.49.198])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jmXcb0cBLz2yDD
	for <openbmc@lists.ozlabs.org>; Sat, 12 Dec 2026 14:54:05 +1100 (AEDT)
Received: from AAStation.lan (unknown [58.206.232.49])
	by smtp.qiye.163.com (Hmail) with ESMTP id 70a9784d3;
	Sat, 12 Dec 2026 11:48:56 +0800 (GMT+08:00)
From: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
To: Jonathan Cameron <jic23@kernel.org>,
	linux-iio@vger.kernel.org
Cc: Andrew Jeffery <andrew@codeconstruct.com.au>,
	Avi Fishman <avifishman70@gmail.com>,
	Tomer Maimon <tmaimon77@gmail.com>,
	Tali Perry <tali.perry1@gmail.com>,
	Patrick Venture <venture@google.com>,
	Nancy Yuen <yuenn@google.com>,
	Benjamin Fair <benjaminfair@google.com>,
	David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	openbmc@lists.ozlabs.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] iio: adc: npcm: initialize the wait queue before requesting the IRQ
Date: Sat, 12 Dec 2026 11:48:53 +0800
Message-ID: <20261212034854.2883955-1-yuanfuxie@stu.pku.edu.cn>
X-Mailer: git-send-email 2.43.0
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
X-HM-Tid: 0aa2685e3c6803a1kunm86dd93bd10096b
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlCQh4aVkwZQhkYTxhDHU1JTFYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlOQ1VJS01VSUhJVU9CWVdZFhoPEhUdFFlBWU9LSFVKS0lCQ0
	JKVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=QU839HPqVjRr5FIc3XNhOPu9026bJdqcmdQM3aD3v/ANQPD5Q5RVsnacukWoe44FmSZE0KpWJYjb4c0HNMECG/hKQcYs0AjZwgrhWoYPq4hgjiv94QnAD9WF6scxMkagL+QnmFPxzZHIHTcT0h0Br9Zk+ZN+9JyKdnZU+rZMtho=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=GMB7MaiPOgwRpuw8BkXy8MFdwbYjb9w5kGnYUHmm9Z0=;
	h=date:mime-version:subject:message-id:from;
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

npcm_adc_probe() registers npcm_adc_isr with devm_request_irq() at
drivers/iio/adc/npcm_adc.c:249, but initializes info->wq with
init_waitqueue_head() only at :278.  info comes from
devm_iio_device_alloc(), which zeroes it, so throughout that window
info->wq is an all-zero wait_queue_head.

The interrupt line is live as soon as devm_request_irq() returns, and the
window also contains calls that can sleep (devm_regulator_get_optional(),
regulator_enable()).  Before :249 the only access to NPCM_ADCCON is the
ioread32() at :240, which computes the sample rate; the first writes are
the REFSEL updates at :263/:274, still after the request, and they leave
the other bits as they are.  ADC_EN and INT_EN are written only at
:281-:284, after :278.  An interrupt from the controller in this window
therefore needs the ADC and its interrupt to be enabled already, for
instance by firmware or the bootloader.

If NPCM_ADCCON_ADC_INT_ST is set in NPCM_ADCCON when npcm_adc_isr() runs
there, npcm_adc_isr() takes the branch at :106 and calls
wake_up_interruptible(&info->wq) at :108.  __wake_up_common() then walks
wq_head->head, whose next pointer is still NULL, and follows the
resulting pointer in interrupt context.

A trimmed report from an x86_64 KASAN build, with the unmodified driver
and an interrupt injected right after devm_request_irq() returned:

 BUG: KASAN: null-ptr-deref in __wake_up_common+0x5f/0x140
 Read of size 8 at addr 0000000000000000 by task repro/87
 CPU: 1 UID: 0 PID: 87 Comm: repro Tainted: G           O        7.4.0-rc6 #2 PREEMPT(lazy)
 Call Trace:
  <IRQ>
  __wake_up_common+0x5f/0x140
  __wake_up+0x36/0x60
  npcm_adc_isr+0x77/0x90 [npcm_adc]
  __handle_irq_event_percpu+0x115/0x430
  handle_simple_irq+0xdf/0x100
  irq_sim_handle_irq+0x165/0x170
  </IRQ>
 RIP: 0010:__wake_up_common+0x5f/0x140
 RBP: 0000000000000000 R08: 0000000000000001 R09: fffffbfff0c48714
 CR2: 0000000000000000 CR3: 000000000a36f005 CR4: 0000000000770ef0
 Kernel panic - not syncing: Fatal exception in interrupt

Move init_waitqueue_head() above platform_get_irq(), so the wait queue is
usable before the handler can run.  The error paths below that point do
not change: init_waitqueue_head() initializes a field of the already
allocated info and takes no resource, so no failure exit needs a matching
undo.

Fixes: 9bf85fbc9d8f ("iio: adc: add NPCM ADC driver")
Cc: stable@vger.kernel.org
Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
---

Tested in a QEMU guest on Linux 7.4-rc6 with KASAN and lockdep.  The
npcm_adc module was built from the unmodified source; a test module
provided the device tree node, the clock and reset providers, an irq_sim
interrupt controller and a RAM page as the register block, preset
NPCM_ADCCON_ADC_INT_ST, and injected interrupts while a kretprobe held the
probe for 1500 ms after devm_request_irq().  The report above appeared in 3/3
runs.  With this patch applied, the same injection in the same window and
again after the window produced no report and the probe completed, in 2/2
runs.  checkpatch --strict is clean.  The patch applies to master
b3b75d4f18c4, where the order is unchanged.

A reproducer is available privately on request.

 drivers/iio/adc/npcm_adc.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/iio/adc/npcm_adc.c b/drivers/iio/adc/npcm_adc.c
index a25c15b38759..693d371a944d 100644
--- a/drivers/iio/adc/npcm_adc.c
+++ b/drivers/iio/adc/npcm_adc.c
@@ -242,6 +242,8 @@ static int npcm_adc_probe(struct platform_device *pdev)
 	div = div >> NPCM_ADCCON_DIV_SHIFT;
 	info->adc_sample_hz = clk_get_rate(info->adc_clk) / ((div + 1) * 2);
 
+	init_waitqueue_head(&info->wq);
+
 	irq = platform_get_irq(pdev, 0);
 	if (irq < 0)
 		return irq;
@@ -275,8 +277,6 @@ static int npcm_adc_probe(struct platform_device *pdev)
 			  info->regs + NPCM_ADCCON);
 	}
 
-	init_waitqueue_head(&info->wq);
-
 	reg_con = ioread32(info->regs + NPCM_ADCCON);
 	reg_con |= NPCM_ADC_ENABLE;
 

