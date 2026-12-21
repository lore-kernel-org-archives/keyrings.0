Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797833692;
	b=H/ovvY5BS8O99G1ALxP2ri3Pwh9qPHz9iQGhd7odFBp30JhlyFXih9hALDRl/232DfYq
	 ieJmvFHTRW36R0WzTiOiou8zmzSTo9U1BGsFeVpL3+2nsu3DtPHfBNMIsO8WCUxUjFJtS
	 Ov0+s+EAunWPyVr7bYi79W/HGWJn0mc052kglLo7LSFhgR8fL4oFAeZ4prgPc842Im2wA
	 RcHNA6eBRwCWDtiC9DReAQ2Fbq9WM/h4Wv0e8OxifjioklJBbQwxqAdc3dWRka6dr3zaY
	 BWjYR4qhviK+0Oa8UOj9jaN9FD5YWGLqaZvMsp21VUWKkqMNflhK9yTyrTTPalCl0dQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797833692;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=d5Tq4BTwQdORTFLEFayjFeVFFHG52a5O1SRjDVhad3g=;
	b=UMuuFyzEkSF3UpP42onUFZLRQl/mLvqPGm1clKRBcP6rPU+NNXzCUPUE9I9HnoNIbHM2
	 w5zxg5sciHfyfCSQfzbNpozIBf7V29vWrUjO8ysRfTADwRS8l3LpAYmGiejD20YX/sJxi
	 jSHaJkj/5Yu0T+rzRE1u67IbLkdYaWgJNwJbr4qevwWDZ/xGMeYtrCYmqnwLHLYPom1Rx
	 IMqr+8bx4g0QRfU0LU1KZVkhO6KHZSi4j8h4sjqg8MvX5SwU4X58MuN6QEPMlcv2ZvGYn
	 /0rpUZTZxrIw8b1Of9gvh/rXm0aYXgXFi9NuUFJZK4gtmxKaq+UjtsUKYX0AsatHPdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Fx63vNtN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 6BD1E606A333;
	Mon, 21 Dec 2026 06:14:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Fx63vNtN
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id B092F1F000D9;
	Mon, 21 Dec 2026 06:14:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797833692;
	bh=d5Tq4BTwQdORTFLEFayjFeVFFHG52a5O1SRjDVhad3g=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Fx63vNtNFjQvdRIBhW8/EVxUtJAmEXaHsVzxhGensWgJWNAnsp1RobDZfX9e+q7Zr
	 Nvd764S8aCL4ITUL9UYiRx9f5HvE0WLoMkw7LljQ/yhSTiPZKBTLdQvVguUWjybYtG
	 ufs9hSh9gnLriz18Zy9V3gQgqu5WB44Xo9HAmaeo7GGHv+H6GrvA2XvN4bXLGYNOfx
	 RDUmX9YfX7gPFNwiBXdUbA3V59cbG17L0uM8TiI9YEza4uSSgqSwl8W1PyQNifxRyH
	 YTXIOxBfTTGvZ8E9TwL/P6QIzvFhFpqL70ZLjrCx0qzupiXQeZWdCEWndJ93mhj387
	 fufKXj+cYlxyg==
From: Jarkko Sakkinen <jarkko@kernel.org>
To: linux-integrity@vger.kernel.org
Cc: Jarkko Sakkinen <jarkko@kernel.org>,
	keyrings@vger.kernel.org,
	linuxppc-dev@lists.ozlabs.org,
	linux-security-module@vger.kernel.org,
	Ard Biesheuvel <ardb@kernel.org>,
	Arun Menon <armenon@redhat.com>,
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
	David Howells <dhowells@redhat.com>,
	Eric Biggers <ebiggers@kernel.org>,
	James Bottomley <James.Bottomley@HansenPartnership.com>,
	James Morris <jmorris@namei.org>,
	Jasob Gunthorpe <jason.gunthorpe@obsidianresearch.com>,
	Jason Gunthorpe <jgg@ziepe.ca>,
	Jonathan McDowell <noodles@meta.com>,
	Madhavan Srinivasan <maddy@linux.ibm.com>,
	Michael Ellerman <mpe@ellerman.id.au>,
	Mimi Zohar <zohar@linux.ibm.com>,
	Nicholas Piggin <npiggin@gmail.com>,
	Paul Moore <paul@paul-moore.com>,
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
	Roberto Sassu <roberto.sassu@huawei.com>,
	"Serge E. Hallyn" <serge@hallyn.com>,
	Shrikanth Hegde <sshegde@linux.ibm.com>,
	Siddharth Chintamaneni <sidchintamaneni@gmail.com>,
	Stefan Berger <stefanb@linux.vnet.ibm.com>,
	Stefano Garzarella <sgarzare@redhat.com>,
	Jarkko Sakkinen <jarkko.sakkinen@opinsys.fi>
Subject: [PATCH 2/7] tpm: ibmvtpm: Release resources when probe fails
Date: Mon, 21 Dec 2026 08:14:17 +0200
Message-ID: <20261221061422.2218551-3-jarkko@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261221061422.2218551-1-jarkko@kernel.org>
References: <20261221061422.2218551-1-jarkko@kernel.org>
X-Mailing-List: keyrings@vger.kernel.org
List-Id: <keyrings.vger.kernel.org>
List-Post: <mailto:keyrings@vger.kernel.org>
List-Help: <mailto:keyrings+help@vger.kernel.org>
List-Subscribe: <mailto:keyrings+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:keyrings+unsubscribe@vger.kernel.org>
List-Owner: <mailto:keyrings+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

From: Jarkko Sakkinen <jarkko.sakkinen@opinsys.fi>

tpm_ibmvtpm_probe() returns a tpm_chip_register() error without
releasing the IRQ, CRQ or DMA buffers. The other failures after
request_irq() also leave the IRQ registered.

Route those failures through free_irq() before releasing the CRQ and
DMA buffers. Return the original probe error.

Fixes: afb5abc262e9 ("tpm: two-phase chip management functions")
Signed-off-by: Jarkko Sakkinen <jarkko.sakkinen@opinsys.fi>
---
 drivers/char/tpm/tpm_ibmvtpm.c | 51 +++++++++++++++++++++-------------
 1 file changed, 31 insertions(+), 20 deletions(-)

diff --git a/drivers/char/tpm/tpm_ibmvtpm.c b/drivers/char/tpm/tpm_ibmvtpm.c
index 98e0fea94b59..e0e08e1b9509 100644
--- a/drivers/char/tpm/tpm_ibmvtpm.c
+++ b/drivers/char/tpm/tpm_ibmvtpm.c
@@ -618,7 +618,7 @@ static int tpm_ibmvtpm_probe(struct vio_dev *vio_dev,
 	ibmvtpm = kzalloc_obj(struct ibmvtpm_dev);
 	if (!ibmvtpm) {
 		dev_err(dev, "kzalloc for ibmvtpm failed\n");
-		goto cleanup;
+		goto out_free_state;
 	}
 
 	ibmvtpm->dev = dev;
@@ -628,7 +628,7 @@ static int tpm_ibmvtpm_probe(struct vio_dev *vio_dev,
 	crq_q->crq_addr = (struct ibmvtpm_crq *)get_zeroed_page(GFP_KERNEL);
 	if (!crq_q->crq_addr) {
 		dev_err(dev, "Unable to allocate memory for crq_addr\n");
-		goto cleanup;
+		goto out_free_state;
 	}
 
 	crq_q->num_entry = CRQ_RES_BUF_SIZE / sizeof(*crq_q->crq_addr);
@@ -639,7 +639,7 @@ static int tpm_ibmvtpm_probe(struct vio_dev *vio_dev,
 
 	if (dma_mapping_error(dev, ibmvtpm->crq_dma_handle)) {
 		dev_err(dev, "dma mapping failed\n");
-		goto cleanup;
+		goto out_free_crq_page;
 	}
 
 	rc = plpar_hcall_norets(H_REG_CRQ, vio_dev->unit_address,
@@ -649,20 +649,20 @@ static int tpm_ibmvtpm_probe(struct vio_dev *vio_dev,
 
 	if (rc) {
 		dev_err(dev, "Unable to register CRQ rc=%d\n", rc);
-		goto reg_crq_cleanup;
+		goto out_unmap_crq;
 	}
 
 	rc = request_irq(vio_dev->irq, ibmvtpm_interrupt, 0,
 			 tpm_ibmvtpm_driver_name, ibmvtpm);
 	if (rc) {
 		dev_err(dev, "Error %d register irq 0x%x\n", rc, vio_dev->irq);
-		goto init_irq_cleanup;
+		goto out_free_crq;
 	}
 
 	rc = vio_enable_interrupts(vio_dev);
 	if (rc) {
 		dev_err(dev, "Error %d enabling interrupts\n", rc);
-		goto init_irq_cleanup;
+		goto out_free_irq;
 	}
 
 	init_waitqueue_head(&ibmvtpm->wq);
@@ -675,42 +675,53 @@ static int tpm_ibmvtpm_probe(struct vio_dev *vio_dev,
 
 	rc = ibmvtpm_crq_send_init(ibmvtpm);
 	if (rc)
-		goto init_irq_cleanup;
+		goto out_free_irq;
 
 	rc = ibmvtpm_crq_get_version(ibmvtpm);
 	if (rc)
-		goto init_irq_cleanup;
+		goto out_free_irq;
 
 	rc = ibmvtpm_crq_get_rtce_size(ibmvtpm);
 	if (rc)
-		goto init_irq_cleanup;
+		goto out_free_irq;
 
 	if (!wait_event_timeout(ibmvtpm->crq_queue.wq,
 				ibmvtpm->rtce_buf != NULL,
 				HZ)) {
 		rc = -ENODEV;
 		dev_err(dev, "CRQ response timed out\n");
-		goto init_irq_cleanup;
+		goto out_free_irq;
 	}
 
-
 	if (!strcmp(id->compat, "IBM,vtpm20"))
 		chip->flags |= TPM_CHIP_FLAG_TPM2;
 
-	return tpm_chip_register(chip);
-init_irq_cleanup:
+	rc = tpm_chip_register(chip);
+	if (!rc)
+		return 0;
+
+out_free_irq:
+	free_irq(vio_dev->irq, ibmvtpm);
+out_free_crq:
 	do {
 		rc1 = plpar_hcall_norets(H_FREE_CRQ, vio_dev->unit_address);
 	} while (rc1 == H_BUSY || H_IS_LONG_BUSY(rc1));
-reg_crq_cleanup:
+
+	/* The IRQ handler may have allocated the RTCE buffer. */
+	if (ibmvtpm->rtce_buf) {
+		dma_unmap_single(dev, ibmvtpm->rtce_dma_handle,
+				 ibmvtpm->rtce_size, DMA_BIDIRECTIONAL);
+		kfree(ibmvtpm->rtce_buf);
+	}
+out_unmap_crq:
 	dma_unmap_single(dev, ibmvtpm->crq_dma_handle, CRQ_RES_BUF_SIZE,
 			 DMA_BIDIRECTIONAL);
-cleanup:
-	if (ibmvtpm) {
-		if (crq_q->crq_addr)
-			free_page((unsigned long)crq_q->crq_addr);
-		kfree(ibmvtpm);
-	}
+out_free_crq_page:
+	free_page((unsigned long)crq_q->crq_addr);
+out_free_state:
+	dev_set_drvdata(dev, NULL);
+	dev_set_drvdata(&chip->dev, NULL);
+	kfree(ibmvtpm);
 
 	return rc;
 }
-- 
2.47.3

