Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798890325;
	b=lw4C7Tc/lQ24l6CuLZ00vKD6Z6h5zzzRwEiI0sQTAWXJ7yW5DOBiZCIDS3U+qnFQW3w0
	 u6LT4c+Y+AHAi9z/JHOOy+PVYfm6yj/tWly0AbXV9kOpYeInsjrqzdgkN4kxV66TvWThZ
	 /n5pm/5RnrpxWiir8MG55LnUSfSCA1laTwJHyLkWF2xEBf/0kQAUSDt0FAk3vI7Fu8fKw
	 KDCIyrAMH22RZpK7C/sDEYH4yAGmYmtIw1OsCwW+rfYimVrPASa/qOQO2N/t2nIG8X/Pf
	 Iztwlyr6XVrspAw4pnjaCtuya0IlisU6ILKEdXsTCU9wsENRnJe1SNXzLQkjBLBAA7Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798890325;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=ejsvTxDtlLQcrwzVlzM2YpMuJyzslGVjzxH9rShuGZY=;
	b=CfORekZZ5eISFQsFmIi6TwtwYsPM/tpgBWocPlhka7XfL6sYLQX498sWe39YlC8mfd9j
	 v/85MR5wwAVt6duaPD8mR4aXjr+4rrgML7vu5nQ/pgIj8nK9zKi/CAXsLlMl6eeEglP9X
	 ZObzwdOhtgc+Yc0/uquwhCV+2PoJQ2vYm2/QSgzEOBvdH9BIjR8vGCo7kA5DmhPni0lii
	 0QeW2RVTYhneRYtZPW+664mhzILyvdDiaHZs+rh6IRBPPny7JREZauybutSUGXDx70Jc5
	 PM0DPvjqaFLIhaDt694ympY6euQHdwy5lQX0vorLrKF9w/WAiNcYdbmRR2JCPmO+IAw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="X/Sf72q7";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A11B3606A68A;
	Sat,  2 Jan 2027 11:45:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X/Sf72q7
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798890325;
	b=NNFECxf3447tGKqhnS3wl5h5roeipav055g8hy+JP30NlMsfIfazcVE6nZ2UaiOCiEyV
	 GNSTl+5yKeJOBfeySsbNvTwqxSjOEqrc4AfU2tNhWTed5Cdb7r+aYG6mWaKlX2tnYTCiQ
	 SqltSKMawKarStWnPKcRVbwjn5ZuUEvt2vwH42LgDN3Dc+33kyuL0s1Aaf92iSOqOzJ0A
	 RJy0AuXDIjxTW5h7cvKO2heZ0kwpmKOlLZQAVn6Otnjiy5/IKXcooiKjFoL6AVE2meaaT
	 lUmbsNAf/PplNXVGk3ro0of118auZ+7lcdL6+xHxGAiYIOe3KTIUiaduKm1RJC9ej1w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798890325;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=ejsvTxDtlLQcrwzVlzM2YpMuJyzslGVjzxH9rShuGZY=;
	b=EF4zwjU9YLi+ImeRbiYLx5dc2YL28jRMgGH99qlc+oYEmCrJFCBTa/rDFPFwe6CgnXyn
	 fpHe0yRykQGBgJTzB8p0tubGaB+b7O6Oz8iqOUllqLA+UTdEGpD5bLlaHHXMv52lFJab5
	 VyE7HOb8Q1BA5OzRxaeZaP/wvxIwb0NaR3dJom16t+9yrgn1kmuQVN1ywh5gbTUKk08L1
	 W7PzdxdWjLxqIqIutlC7eNxcZOamDuubGTkrTQ784RyUZBcU9HIn8xzNtjH9Bxk5d4fRG
	 balmIoI28gIckqIeJqqYc+y1taEtGiEEB24vvdbW8WArAzg59nOfOKDW+W0bUuZ4hhA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id D90941F000E6;
	Sat,  2 Jan 2027 11:45:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798890325;
	bh=ejsvTxDtlLQcrwzVlzM2YpMuJyzslGVjzxH9rShuGZY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=X/Sf72q7hacOYAIhZlvbNa28zH4Q2kAFCqQp7IY7UX7DXJSww8STylnYjjz6oWSrY
	 ysz0f3oAcqQKKpGYL0larJbnIGB3KJTZe6sQ6Ej6/4Rf792/7T00WmdY5nqTSX1atZ
	 eEDcrQuY+ZmeivzxymQNtfH0s+1Cl7Zlznl5p3bCvlyDBHL8mnFR3FPBFiAwdTdUfV
	 aouzUtxZkZPfrMUowZccGYUoHmePoCCZiF/KVlqRFKa/x1sdenNqPAUCedsHgA754Q
	 iEdvByzY3ggwTvxnoXPWBx7txvBm7GuCDuIymTfypOur5BcKdM5+vk7zyfhswuztDi
	 uCLFyoP9zy8Qg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 6AE9659561;
	Sat,  2 Jan 2027 11:45:24 +0000 (UTC)
From: Emir Faruk Topal via B4 Relay <devnull+topalemirfaruk1.gmail.com@kernel.org>
Date: Sat, 02 Jan 2027 14:45:23 +0300
Subject: [PATCH v2 1/2] insert-sys-cert: compare certificates with memcmp()
X-Mailing-List: keyrings@vger.kernel.org
List-Id: <keyrings.vger.kernel.org>
List-Post: <mailto:keyrings@vger.kernel.org>
List-Help: <mailto:keyrings+help@vger.kernel.org>
List-Subscribe: <mailto:keyrings+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:keyrings+unsubscribe@vger.kernel.org>
List-Owner: <mailto:keyrings+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20270102-insert-sys-cert-fixes-v2-1-7dde0f044c1e@gmail.com>
References: <20270102-insert-sys-cert-fixes-v2-0-7dde0f044c1e@gmail.com>
In-Reply-To: <20270102-insert-sys-cert-fixes-v2-0-7dde0f044c1e@gmail.com>
To: zohar@linux.ibm.com, dhowells@redhat.com, jarkko@kernel.org
Cc: linux-kernel@vger.kernel.org, keyrings@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798890323; l=1450;
 i=topalemirfaruk1@gmail.com; s=20270102; h=from:subject:message-id;
 bh=97JwJHpMvkK8wXFcWPXbRNgL5ius9+48iJazigrFXPU=;
 b=pJag2AASy3yNlcYUYA2U8hISu+aC9G5vIQil11Jdqlop2MBt/is2CBQoLDG2UbmEdGSmuxUPb
 QB09WUvqUv9DChXnpjSfKi+dDt1bLiIWBgAC3GJOtbPU+u8SgZ+LfDU
X-Developer-Key: i=topalemirfaruk1@gmail.com; a=ed25519;
 pk=sJyGqxY2+7IhwfepHMbk+wkQRiIqWUk3jbsPfB4XWlc=
X-Endpoint-Received: by B4 Relay for topalemirfaruk1@gmail.com/20270102
 with auth_id=2091
X-Original-From: Emir Faruk Topal <topalemirfaruk1@gmail.com>
Reply-To: topalemirfaruk1@gmail.com

From: Emir Faruk Topal <linuxgundem@protonmail.com>

insert-sys-cert skips the write when the certificate already stored in
vmlinux has the same size and contents as the new file.  The comparison
uses strncmp(), which stops at the first NUL byte.

X.509 certificates are DER encoded and normally contain NUL bytes.  If a
new certificate has the same size as the stored one and the same bytes
up to the first NUL, strncmp() reports a match even when later bytes
differ.  The tool then prints "Certificate was already inserted.",
exits successfully, and leaves vmlinux unchanged.

Compare the certificate bytes with memcmp() instead.  A certificate
that is actually identical is still reported as already inserted.

Fixes: c4c361059585 ("KEYS: Reserve an extra certificate symbol for inserting without recompiling")
Signed-off-by: Emir Faruk Topal <linuxgundem@protonmail.com>
---
 scripts/insert-sys-cert.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/scripts/insert-sys-cert.c b/scripts/insert-sys-cert.c
index 8902836c23..46c8b9b8d8 100644
--- a/scripts/insert-sys-cert.c
+++ b/scripts/insert-sys-cert.c
@@ -387,7 +387,7 @@ int main(int argc, char **argv)
 
 	/* If the existing cert is the same, don't overwrite */
 	if (cert_size == *used &&
-	    strncmp(cert_sym.content, cert, cert_size) == 0) {
+	    memcmp(cert_sym.content, cert, cert_size) == 0) {
 		warn("Certificate was already inserted.\n");
 		exit(EXIT_SUCCESS);
 	}

-- 
2.47.3


