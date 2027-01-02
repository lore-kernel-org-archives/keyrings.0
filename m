Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798890325;
	b=InMfLpibjG7B4DIAXjCnvch86p7UjFwJ3Y8vvq6moKQPEM5t1ek6FiUElRi6txFteyRt
	 setYKdckml2Oyx8SfXJAURD72DLMU5h6noE62dFQqspmq5rIoR4NAiRoPpmR4RukvGXrE
	 uiNYCrla20kfwkfSVEGs/m+mejUlBqWAp3RJWXG4707rJJbraGaRHJnMiZzlEJ5NwFewr
	 eFwD/AOEFNn+w5opM5lUG0lYMwtUlMCmnkAix6wheTh3abliaIqVjo8BC+Gq+Ggbe6xzt
	 AAdbA1EBVYMQnppnm4RCWfehCjBIZ2EVQ+sKJSzxFZ8jGUyfzSpMParT1SI5bC2P2yQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798890325;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=SswIasFaxIvBtyqF0nxGI1AsCW3cZRj2j8Ps+yGrqYE=;
	b=dW6zCp/INjgiuBi2qRsarw+9D+RVje6Qt2D+Tb85Etk1X7oZ+HxvMrI/K4Tt/NtfR0FG
	 g/bhZ+m+cNgKB//mUkimm/czCSkzbXs1EdwmB91Qj/YWBnyWV01xR3V3Ps/DAX3VOIY2d
	 EGQq4lXjZx+zaaB+XwNjgJ2dqJfRuSfh+KqH3SxWgjPHOjzKvDRitxmlGhrKhtNASWypp
	 CpIVOsu1ReKK/aooyb3DsgkKNjKJrK0RCbUQtrVbMtev2iNo3aLwU2AVl1dfbnpiX1G8P
	 pLC+bofrqVhFYqWl2yfs1KoFt02iJaV6KPbNCNquXveQfO8cuEk1zvwrwfxEfgGjahA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E3KIM6Tt;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C43E6606A68D;
	Sat,  2 Jan 2027 11:45:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E3KIM6Tt
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798890325;
	b=VTpCIGwEJPWOlgFG/d3hWHucDAbd+T+lEfFDXHN1rXxtrTJZd6STCvETZTPoBS4GCVJC
	 ArvQS52G2PL29Z4z20EQt+18Ur36tLMgTMt2AY4lXVOHj3xq4qAppd8P8Zrl80VsiR8hs
	 hHau9hbntl+90e1q8k6IpV3KZLMyC2JQUJ3M2BD2MgsZI6A2L9WF69ThABdai3gI/UWCv
	 w4LXN/SNuBjYcH98SQeSKKtfhI9MVDHlmMVnTCYkbkP9UMAl0+p7qcMKe9PV1Q3nPk00P
	 3A0u2N/swbpH7UodSVtGRQMAKLt1aaRtyhivMsyZUdQfeaysA2Yw3elBnkXaJqwhTVg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798890325;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=SswIasFaxIvBtyqF0nxGI1AsCW3cZRj2j8Ps+yGrqYE=;
	b=bJW96qp9NmdyShimPWiX7Z0nTO89Ewv0PhY9OX5MF0RRNQbXfOL9t/12xaUYmBVqAL33
	 O0N/CidYjgjy3FG7aLRJtqjQOdtxC46qoV+IOu2JHI0CklHFZV82mEQoG7jCLU7aofKS6
	 SmfrYofHawK+uq+S52s+TjMpYsA7RiwBnLcOezZHDBnbLTg3khGwwUv8PocLLb9ds3uk/
	 KrT1lacXs+1Sg6Y0jdV0dopV78OleUEMDJWQq5cRpA92p4lC/hdP96Ax5e9PWs/5lGYCz
	 yR5Ie9Ak5Pbi85X9WbUjOphRyy/jMcMkMZG65T6z3YaVT6f2/bJEapfRHjbJ2fnLmMg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 27FF41F000D0;
	Sat,  2 Jan 2027 11:45:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798890325;
	bh=SswIasFaxIvBtyqF0nxGI1AsCW3cZRj2j8Ps+yGrqYE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=E3KIM6TtJyQxXh9Km4Xe+B+UvBq3EI1cwAxzfAF9FkjUy339B+ZxWbdS3kF9HjmeX
	 BhKUiPAws7VmbGfQ2Z6p/Y3Q5fBmmnL1ijHK/DC7vQ4m/nC53SSGX0WPVqQKlLUL50
	 NQMaWLgfYIm1yEONMBWhqh2gG5Lu0cRmKgWV1BmIKHkyG+E8OxYm3aOtMqEB/aPma4
	 ojCf6AgXcjaT8m8P3LGNiApld9Se9xvya8wcs81pnflMITQmLsCBE5IROUBGETAp/1
	 cc9VvCUdJ15I5XMWxzROrWfX5qPxHrBPs5EqJZzKQgpiEqgN3h1U8rZjV5EzLNBrBl
	 sjsFxlk1zqk4Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id AE83059562;
	Sat,  2 Jan 2027 11:45:24 +0000 (UTC)
From: Emir Faruk Topal via B4 Relay <devnull+topalemirfaruk1.gmail.com@kernel.org>
Date: Sat, 02 Jan 2027 14:45:24 +0300
Subject: [PATCH v2 2/2] insert-sys-cert: match System.map symbol names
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
Content-Transfer-Encoding: 7bit
Message-Id: <20270102-insert-sys-cert-fixes-v2-2-7dde0f044c1e@gmail.com>
References: <20270102-insert-sys-cert-fixes-v2-0-7dde0f044c1e@gmail.com>
In-Reply-To: <20270102-insert-sys-cert-fixes-v2-0-7dde0f044c1e@gmail.com>
To: zohar@linux.ibm.com, dhowells@redhat.com, jarkko@kernel.org
Cc: linux-kernel@vger.kernel.org, keyrings@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798890323; l=1459;
 i=topalemirfaruk1@gmail.com; s=20270102; h=from:subject:message-id;
 bh=R43g6vaJXG3DFv835JOJpBWLft8EAeKkwGSRsdEjewY=;
 b=TOlqWr0rC8Xb2jl7Kf5NCC2h5C7Qml6qbFJkaIwUy/wrhxEcrAoDcn5CZwe+5B26A8m0/GJmY
 hjhTBJHEDXbCwx0Molt3FFb35n6cX1o/P1VR5qQ/PWDELyhNjEyEjNC
X-Developer-Key: i=topalemirfaruk1@gmail.com; a=ed25519;
 pk=sJyGqxY2+7IhwfepHMbk+wkQRiIqWUk3jbsPfB4XWlc=
X-Endpoint-Received: by B4 Relay for topalemirfaruk1@gmail.com/20270102
 with auth_id=2091
X-Original-From: Emir Faruk Topal <topalemirfaruk1@gmail.com>
Reply-To: topalemirfaruk1@gmail.com

From: Emir Faruk Topal <linuxgundem@protonmail.com>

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
Signed-off-by: Emir Faruk Topal <linuxgundem@protonmail.com>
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


