with open('generate_round_tray_multi_plate_3mf.py', 'r') as f:
    lines = f.readlines()

new_lines = []
skip_until = -1
for i, line in enumerate(lines):
    if i <= skip_until:
        continue
    
    # Check for the start of the loop that has the error
    if 'for idx, (diameter, rendered, obj_id, part_id) in enumerate(' in line and 'zip(job.inner_diameters' in lines[i+1]:
        # Keep the first part of the loop that adds objects
        new_lines.append(line)
        new_lines.append(lines[i+1])
        new_lines.append(lines[i+2])
        
        # Start looking for line 260
        j = i + 3
        while j < len(lines) and '# Then add all plates' not in lines[j]:
            new_lines.append(lines[j])
            j += 1
        
        # We found line 260 or end of file.
        # Now we need to close the first list.extend and the loop.
        # Line 259 was: "  </object>",
        # Line 260 is: # Then add all plates
        
        # Actually, let's just rewrite the whole function _build_model_settings_config
        pass

# Redoing with a simpler approach: replace the entire function
