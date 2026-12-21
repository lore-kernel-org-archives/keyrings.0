Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797833699;
	b=hx0g2AmV2vPGY63s1d76KXvZn7MNk7mE6pbrBm55L/p5Ye6mScfR8DBQ/k1GMppLuVtn
	 JYh93S4Zd6a0r6O7NuWAICOsbGFRBrLhF9d5pMXAXGnLs5GC74jGhjT+q19WXV/lQoUyI
	 YdW6JqL5r9oCfCk8bXmCv0vh7uEoMwZvNInj2YLtfgoiovIFHGvzHwzIz79qoXPHpz9sa
	 NeNlERmzbgPLY/sOXN7o9uVHCjK+ghWTfgwn8SRtVphXC1y3Akb7RyznUcTDx/jn/d5xy
	 tAZg+NGeJJcPvQIKbk+0JW5TXYNHPzULlhWa1zVo5tjauooN1fVozkQAOyPh+TmKVzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797833699;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=2ytLgjPgM/vsuhIkjORCOfcKx3N6sC0lc5R2VNQ65NM=;
	b=N6Nb3WuawDY6koYgeHzypnTQxhYZVNunsCTrNF7CgkD88/PDzVX/bJlLnkOspJ0FH2Gx
	 xngkzFggpsYW7w3sjy8zHK9BzN2BhSWqVpPEwvlzgGt3YX3k8nNuQCLcW/UfGN7leDe5e
	 raU0bcBbfhxlnkgbvDgcnOtyILQl6sxL3fbdZ1BUx5seQerYWmJ4y/0Ody63gKpEYUwPO
	 /JD9EMHnxP0iKP+0lucD2IW+EnBcD2aNI51U5B68fAaU7ibAXQotBqdsI6Y56Z7xTmFGT
	 FDs+iZmX7A8q7vELeJ+/QEp80smhQxlYsfeXVjj42OmA7Y91iVSp2qc9RvJaFVKDaDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cJQn261a;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 9609E606A333;
	Mon, 21 Dec 2026 06:14:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cJQn261a
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id DFA5B1F000DE;
	Mon, 21 Dec 2026 06:14:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797833699;
	bh=2ytLgjPgM/vsuhIkjORCOfcKx3N6sC0lc5R2VNQ65NM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=cJQn261aZtxMrtDVI9h7FsUoKm+tcWM5YXI62MPzT1WPkJ4kudNjJPH24oSpXYHjp
	 NdMkZCdWgFxKS2Ac+OJqmvL0xRBjMZyj6Qtm+2wdiEjkeNoopGV4nO2SYjEUkcynhA
	 Q9FL6q6lf1/I18leCkjNoFQV0EdSk0VSa5l7/fTNu05Nt96uBrr7x1R7Gb6rwEKaCq
	 ZPlxezcW1uBFUEqDl8/nDB3jWgz5PetHl2o0x3kCfjk55yxA84XYum77+mdb78R6Qz
	 wZLJNlttlUc03ya8Sb9j24JqYaKIIqwHQ5/DsuHaFpPbuHwuaLmTdHs/sJit5QEWtQ
	 SmX6xebKMRG3Q==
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
Subject: [PATCH 4/7] tpm2-sessions: Reject mismatched response session attributes
Date: Mon, 21 Dec 2026 08:14:19 +0200
Message-ID: <20261221061422.2218551-5-jarkko@kernel.org>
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

The response HMAC uses the command's session attributes without checking
the byte returned by the TPM. Reject mismatched attributes before computing
the HMAC.

Fixes: 1085b8276bb4 ("tpm: Add the rest of the session HMAC API")
Link: https://lore.kernel.org/r/32a8d3f585f08d3f19a591c456fc6cf597627dd8.camel@HansenPartnership.com
Signed-off-by: Jarkko Sakkinen <jarkko.sakkinen@opinsys.fi>
---
 drivers/char/tpm/tpm2-sessions.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/char/tpm/tpm2-sessions.c b/drivers/char/tpm/tpm2-sessions.c
index 0ac7386e7d42..5aea044b5f6d 100644
--- a/drivers/char/tpm/tpm2-sessions.c
+++ b/drivers/char/tpm/tpm2-sessions.c
@@ -831,6 +831,8 @@ int tpm_buf_check_hmac_response(struct tpm_chip *chip, struct tpm_buf *buf,
 	memcpy(auth->tpm_nonce, &buf->data[offset_s], len);
 	offset_s += len;
 	attrs = tpm_buf_read_u8(buf, &offset_s);
+	if (attrs != auth->attrs)
+		goto out;
 	len = tpm_buf_read_u16(buf, &offset_s);
 	if (offset_s + len != tpm_buf_length(buf))
 		goto out;
-- 
2.47.3

