Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798879651;
	b=cw7G7UYUFtworlA5rPhAh7zJ5KiV9nTwaOw/HmOOuCk1NypJiJkgfWG4pUNX+ASEvfX5
	 5VipdtHyPnoS6248uv/FpAyOvJuHJ+R9fE/B/yp3Cj13GgjhGQ7tABcBFXZLHd5zycE3K
	 1ykiUfJhboVxEL3aWBodis4M4yTPPmEk6KwdX7ICx9T0KN/ZbBLfkmrSxiGtOrZnXCHH0
	 qh6HxGAKii2qVQagwam8XlM8g/oVEXy2JG8K77YXFCrPH2NmnJ+Adb0G70JJisTD5vs1j
	 0ZCZcunUWlbGZt2H3rYHt7gnon9XdQfeXNzUuHv/WRLF4KU5UX6PpBtC78ONy/hqYrA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798879651;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=E3x8fipzqon9ZiyBoUeI1aEVYOlF9A/jXDNsR47reuY=;
	b=DHreOiy+St4PPgqJaLhXLLSS71y8E2SYtfUnFhByDjSCH6HAUDX0BdFL37fA4nZr2EoB
	 HWbxw5rgNGnoOVTTPs8v3HHB2kDftShk60PvJN9TARVV1jx/zDiep86x05UsnkcS4IF96
	 Z62ccGtXO6Ikh3xN17TkqUwINSudRDiWtZomiMB/aynUmO5lZUJAJzClixb8/eaCPwe+L
	 GwTrqymaPDBcHdPyKjWTnNn5SFlDfHWSO425Ll6dA66AYtpQHchfABrtqLeqBUVsgQTk5
	 rjqwOQ1W+Xk4YzmnWo8uIu1kbsA/dUnMk8Kuib1GX/C/Vz7yTMBe9TB4bpOpWqnTg3g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lFi5h6YN;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01738606A690;
	Sat,  2 Jan 2027 08:47:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lFi5h6YN
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798879650;
	b=s/bYVZt6EJvdU8o8cvxEB3ARG5LyVqkJC4WrbKEiLb6xg11VyBvuWpdTgw9VfFddVFVr
	 5MeJHz+RvjHnMpj3oq8uZ57aNXwl5WmmW65pL8ij149a9F23XYSzVcjaU/GWVXidLcnMF
	 kcuy/CMOt0FVxWW7gF7dZaOAfCCW4zqGXd4y3TUIl4VMQy+e6h37mOZY/q6NobnoHxt7g
	 i7ShwqWuluIws1F7NuGyhax0gHc8930E86JZvQHWILMOOV6bM2w5EFabZZE3gY/xIJGzy
	 Yve84p4QNxpkJAVGJblaA2qi99XOk88tCmeOnSBPHLPnurv59nuhirSNo7BhLHMdo5g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798879650;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=E3x8fipzqon9ZiyBoUeI1aEVYOlF9A/jXDNsR47reuY=;
	b=RD+IuS76r5IVgmvc9Q06HVPu1It1QJEIfoDruP5ricbJVjAqEwBEQdRxZzodO/mZEfxe
	 eCTqzCbraGFDN1ppga+h3GL36PnuqeWFpsNefsmvrSJ6XMrKgQq2oNUbAu6UsRIYLjHCl
	 ZqKCWqFjxlQ9PeAblmGXNWR0SzT8LpothY7iV6C1P0YSont9kp3ouPDdg6L9V8hs3e+Jv
	 wIYEvjCkrfkTU+VH6Li2yRqO0lPhvdnoPJm3uHJWG6SofCAO36+Z9VQy1ydYYv2XRnr2A
	 KN60OH5ssKUMn1JFu9o3YVPoJia8Veq+ShNTLNLvWqwkbnO7iuSeqtQtjt5bF1s8v4Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 3DC4C1F000D8;
	Sat,  2 Jan 2027 08:47:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798879650;
	bh=E3x8fipzqon9ZiyBoUeI1aEVYOlF9A/jXDNsR47reuY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=lFi5h6YNLOlIgMbgPwQL1xRQHaIy7shM2CLsyy/EXX9nG7N2Ef/GENz/5HfRHQ47l
	 knT/4i351+yw41clVkjxvpvn/BB31X6IY1/LCJ7oAsP1OUoAUlk4Wn2EJPXhAFDa4L
	 /dUduBCEzCpFPXm/aNSimMdjh8siYyq6Tt+A4EkXMAmJz1JW+XuJDzQfhuTqFqc8/7
	 w3LCiSzyJZA5/Lj8A8A/24DvQ8HvkdKDTTnIjk5y9TjZjBm7KdwEFTRwrUgIw+PpbH
	 jGTN5CQWPCo0jnPZlh+JdIdCQw/hmFDLtUF0m6c3YpP9fnNo9ul6cCYZmJyo4RrOKH
	 hjAOTeowY+zrg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id C2029594FA;
	Sat,  2 Jan 2027 08:47:29 +0000 (UTC)
From: Emir Faruk Topal via B4 Relay <devnull+topalemirfaruk1.gmail.com@kernel.org>
Date: Sat, 02 Jan 2027 11:47:30 +0300
Subject: [PATCH RESEND 2/2] insert-sys-cert: match System.map symbol names
 exactly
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
Message-Id: <20270102-insert-sys-cert-fixes-v1-2-3b2a340ace84@gmail.com>
References: <20270102-insert-sys-cert-fixes-v1-0-3b2a340ace84@gmail.com>
In-Reply-To: <20270102-insert-sys-cert-fixes-v1-0-3b2a340ace84@gmail.com>
To: jarkko@kernel.org, zohar@linux.ibm.com, dhowells@redhat.com
Cc: linux-kernel@vger.kernel.org, keyrings@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798879648; l=1458;
 i=topalemirfaruk1@gmail.com; s=20270102; h=from:subject:message-id;
 bh=hraQredv7nNRPUWm61rr7eoTt4oyCfZztPipedPg884=;
 b=42C2tXkSWmCjUDyE+WWyPteHE1NRbuZus6fP1+7zuSAzrPYEL1nPDpB6fmvAG1OAx4TrRonuT
 R/DSVEs9uJtCGBIfO3aNm/rPKUP4PDeRMp3SaJKykz4ALSKfYlTx8QG
X-Developer-Key: i=topalemirfaruk1@gmail.com; a=ed25519;
 pk=sJyGqxY2+7IhwfepHMbk+wkQRiIqWUk3jbsPfB4XWlc=
X-Endpoint-Received: by B4 Relay for topalemirfaruk1@gmail.com/20270102
 with auth_id=2091
X-Original-From: Emir Faruk Topal <topalemirfaruk1@gmail.com>
Reply-To: topalemirfaruk1@gmail.com
Content-Transfer-Encoding: 7bit

From: Emir Faruk Topal <topalemirfaruk1@gmail.com>

When the ELF symbol table is missing, get_symbol_from_map() finds a
symbol by searching each System.map line with strstr().  strstr()
matches a substring, so the name "system_extra_cert" also matches the
line for "system_extra_cert_used".

If "system_extra_cert_used" appears first, the certificate symbol is
resolved to that other symbol.  The reserved size is then computed as
zero, and insertion fails with "Certificate is larger than the reserved
area!" even though the certificate fits.

Compare the symbol name at the end of the line instead.  Terminate the
line at the newline, take the text after the last space, and require an
exact match.

Fixes: c4c361059585 ("KEYS: Reserve an extra certificate symbol for inserting without recompiling")
Signed-off-by: Emir Faruk Topal <topalemirfaruk1@gmail.com>
---
 scripts/insert-sys-cert.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/scripts/insert-sys-cert.c b/scripts/insert-sys-cert.c
index 46c8b9b8d8..ebc4ca8f9c 100644
--- a/scripts/insert-sys-cert.c
+++ b/scripts/insert-sys-cert.c
@@ -109,9 +109,11 @@ static void get_symbol_from_map(Elf_Ehdr *hdr, FILE *f, char *name,
 			err("Missing line ending.\n");
 			return;
 		}
-		n = strstr(l, name);
-		if (n)
+		*p = '\0';
+		n = strrchr(l, ' ');
+		if (n && strcmp(n + 1, name) == 0)
 			break;
+		n = NULL;
 	}
 	if (!n) {
 		err("Unable to find symbol: %s\n", name);

-- 
2.47.3


